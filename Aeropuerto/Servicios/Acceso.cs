using System.Data;
using System.Security.Claims;
using Aeropuerto.Models;
using Microsoft.AspNetCore.Authentication.Cookies;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Npgsql;
using Postgre = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Servicios;

public sealed class Acceso(MotorDeDatos motor, IPasswordHasher<string> hasher)
{
    public const string Administrador = "Administrador";
    public const string Cliente = "Cliente";
    public const string ClaimMotor = "Motor";
    internal static readonly string[] CuentasDeCarga = ["carga_aeropuerto_v3", "agente_demo_v3", "supervisor_demo_v3"];

    public record Cuenta(int Id, string Usuario, string Nombre, string Correo, string Hash, string? Rol, DateTime? Modificada);

    public static int Id(ClaimsPrincipal principal) => int.Parse(principal.FindFirstValue(ClaimTypes.NameIdentifier)!);

    private IQueryable<Cuenta> Cuentas(int? id, string? usuario) => motor.UsaPostgreSql
        ? motor.Postgres.Usuarios.Where(u => u.Estatus == MotorDeDatos.Activo && (id.HasValue ? u.IdUsuario == id.Value : u.NombreUsuario == usuario)).Select(u => new Cuenta(
            u.IdUsuario, u.NombreUsuario, u.NombreCompleto, u.Correo, u.ContrasenaHash,
            u.RolAsignado.Estatus == MotorDeDatos.Activo ? u.RolAsignado.Nombre : null,
            u.FechaModificacion))
        : motor.Sql.Usuarios.Where(u => u.Estatus == MotorDeDatos.Activo && (id.HasValue ? u.IdUsuario == id.Value : u.NombreUsuario == usuario)).Select(u => new Cuenta(
            u.IdUsuario, u.NombreUsuario, u.NombreCompleto, u.Correo, u.ContrasenaHash,
            u.RolAsignado.Estatus == MotorDeDatos.Activo ? u.RolAsignado.Nombre : null,
            u.FechaModificacion));

    public Task<Cuenta?> Buscar(int id, CancellationToken ct) =>
        Cuentas(id, null).SingleOrDefaultAsync(ct);

    internal async Task<string[]> Administradores(CancellationToken ct)
    {
        const bool activo = MotorDeDatos.Activo;
        return motor.UsaPostgreSql
            ? await motor.Postgres.Usuarios.Where(u => u.Estatus == activo && u.RolAsignado.Estatus == activo &&
                    u.RolAsignado.Nombre == Administrador && !CuentasDeCarga.Contains(u.NombreUsuario))
                .OrderBy(u => u.NombreUsuario).Select(u => u.NombreUsuario).ToArrayAsync(ct)
            : await motor.Sql.Usuarios.Where(u => u.Estatus == activo && u.RolAsignado.Estatus == activo &&
                    u.RolAsignado.Nombre == Administrador && !CuentasDeCarga.Contains(u.NombreUsuario))
                .OrderBy(u => u.NombreUsuario).Select(u => u.NombreUsuario).ToArrayAsync(ct);
    }

    internal static Task<OpcionCatalogo[]> RolesDisponibles(MotorDeDatos motor, CancellationToken ct) => motor.UsaPostgreSql
        ? motor.Postgres.Roles.Where(r => r.Estatus == MotorDeDatos.Activo &&
                (r.Nombre == Administrador || r.Nombre == Cliente))
            .OrderBy(r => r.Nombre).Select(r => new OpcionCatalogo(r.IdRol, r.Nombre)).ToArrayAsync(ct)
        : motor.Sql.Roles.Where(r => r.Estatus == MotorDeDatos.Activo &&
                (r.Nombre == Administrador || r.Nombre == Cliente))
            .OrderBy(r => r.Nombre).Select(r => new OpcionCatalogo(r.IdRol, r.Nombre)).ToArrayAsync(ct);

    public async Task<Cuenta?> Verificar(string usuario, string contrasena, CancellationToken ct)
    {
        var cuenta = await Cuentas(null, usuario).SingleOrDefaultAsync(ct);
        if (cuenta is null || RolWeb(cuenta.Rol) is null)
            return null;

        try
        {
            if (hasher.VerifyHashedPassword(cuenta.Usuario, cuenta.Hash, contrasena) == PasswordVerificationResult.Failed)
                return null;
        }
        catch (FormatException)
        {
            return null;
        }

        var valor = MotorDeDatos.Ahora;
        if (motor.UsaPostgreSql)
        {
            await using var tx = await motor.Postgres.Database.BeginTransactionAsync(ct);
            await motor.ConfigurarAuditoria(cuenta.Id, ct);
            var cambiadas = await motor.Postgres.Usuarios
                .Where(u => u.IdUsuario == cuenta.Id && u.Estatus == MotorDeDatos.Activo && u.ContrasenaHash == cuenta.Hash)
                .ExecuteUpdateAsync(s => s.SetProperty(u => u.UltimoAcceso, valor), ct);
            if (cambiadas != 1)
                return null;

            // PostgreSQL actualiza FechaModificacion al registrar el acceso. La sesión usa ese valor.
            var actualizada = await Buscar(cuenta.Id, ct);
            await tx.CommitAsync(ct);
            return actualizada;
        }

        await motor.Sql.Usuarios.Where(u => u.IdUsuario == cuenta.Id).ExecuteUpdateAsync(s => s.SetProperty(u => u.UltimoAcceso, valor), ct);
        return cuenta;
    }

    public sealed record PerfilViajero(string Nombres, string Apellidos, DateOnly? FechaNacimiento = null, string? Telefono = null, string? Correo = null);

    public Task<PerfilViajero?> Pasajero(int usuario, CancellationToken ct) => motor.UsaPostgreSql
        ? motor.Postgres.Pasajeros.Where(p => p.IdUsuario == usuario && p.Estatus == MotorDeDatos.Activo)
            .Select(p => new PerfilViajero(p.Nombres, p.Apellidos, p.FechaNacimiento, p.Telefono, p.Correo)).SingleOrDefaultAsync(ct)
        : motor.Sql.Pasajeros.Where(p => p.IdUsuario == usuario && p.Estatus == MotorDeDatos.Activo)
            .Select(p => new PerfilViajero(p.Nombres, p.Apellidos, p.FechaNacimiento, p.Telefono, p.Correo)).SingleOrDefaultAsync(ct);

    public async Task AsegurarPasajero(Cuenta cuenta, CancellationToken ct)
    {
        var partes = cuenta.Nombre.Split(' ', 2, StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
        var perfil = new PerfilViajero(Recortar(partes.FirstOrDefault() ?? cuenta.Usuario),
            Recortar(partes.Length == 2 ? partes[1] : ""));
        await using var tx = await motor.Base.Database.BeginTransactionAsync(IsolationLevel.Serializable, ct);
        if (motor.UsaPostgreSql)
        {
            await motor.ConfigurarAuditoria(cuenta.Id, ct);
            await AsegurarPostgres(cuenta, perfil, ct);
        }
        else
            await AsegurarSql(cuenta, perfil, ct);
        await tx.CommitAsync(ct);
    }

    private static string Recortar(string texto) => texto.Length <= 100 ? texto : texto[..100];

    private async Task AsegurarPostgres(Cuenta cuenta, PerfilViajero perfil, CancellationToken ct)
    {
        var db = motor.Postgres;
        if (await db.Pasajeros.AnyAsync(p => p.IdUsuario == cuenta.Id, ct))
            return;
        db.Add(new Postgre.Pasajeros
        {
            IdUsuario = cuenta.Id, Nombres = perfil.Nombres, Apellidos = perfil.Apellidos,
            Correo = cuenta.Correo, CreadoPor = cuenta.Id
        });
        await db.SaveChangesAsync(ct);
    }

    private async Task AsegurarSql(Cuenta cuenta, PerfilViajero perfil, CancellationToken ct)
    {
        var db = motor.Sql;
        if (await db.Pasajeros.AnyAsync(p => p.IdUsuario == cuenta.Id, ct))
            return;
        db.Add(new Sql.Pasajeros
        {
            IdUsuario = cuenta.Id, Nombres = perfil.Nombres, Apellidos = perfil.Apellidos,
            Correo = cuenta.Correo, CreadoPor = cuenta.Id
        });
        await db.SaveChangesAsync(ct);
    }

    public Task<Cuenta?> Registrar(string usuario, string correo, string nombres, string apellidos,
        string contrasena, CancellationToken ct) =>
        RegistrarConRol(usuario, correo, $"{nombres} {apellidos}", contrasena, Cliente,
            new PerfilViajero(nombres, apellidos), ct);

    internal async Task<bool> RestablecerClave(string usuario, string contrasena, CancellationToken ct)
    {
        var nuevo = hasher.HashPassword(usuario, contrasena);
        var fecha = MotorDeDatos.Ahora;
        if (motor.UsaPostgreSql)
        {
            await using var transaccion = await motor.Postgres.Database.BeginTransactionAsync(ct);
            var id = await motor.Postgres.Usuarios.Where(u => u.Estatus == MotorDeDatos.Activo && u.NombreUsuario == usuario)
                .Select(u => (int?)u.IdUsuario).SingleOrDefaultAsync(ct);
            if (id is null)
                return false;
            await motor.ConfigurarAuditoria(id.Value, ct);
            var actualizadas = await motor.Postgres.Usuarios.Where(u => u.IdUsuario == id.Value && u.Estatus == MotorDeDatos.Activo)
                .ExecuteUpdateAsync(s => s.SetProperty(u => u.ContrasenaHash, nuevo)
                    .SetProperty(u => u.FechaModificacion, fecha).SetProperty(u => u.ModificadoPor, u => u.IdUsuario), ct);
            await transaccion.CommitAsync(ct);
            return actualizadas == 1;
        }

        return await motor.Sql.Usuarios.Where(u => u.Estatus == MotorDeDatos.Activo && u.NombreUsuario == usuario)
            .ExecuteUpdateAsync(s => s.SetProperty(u => u.ContrasenaHash, nuevo)
                .SetProperty(u => u.FechaModificacion, fecha).SetProperty(u => u.ModificadoPor, u => u.IdUsuario), ct) == 1;
    }

    internal async Task<bool> RegistrarAdministrador(string usuario, string correo, string nombre, string contrasena) =>
        await RegistrarConRol(usuario, correo, nombre, contrasena, Administrador, null, CancellationToken.None) is not null;

    private async Task<Cuenta?> RegistrarConRol(string usuario, string correo, string nombre, string contrasena,
        string rol, PerfilViajero? perfil, CancellationToken ct)
    {
        var db = motor.Base;
        await using var transaccion = await db.Database.BeginTransactionAsync(ct);
        var rolAsignado = (await RolesDisponibles(motor, ct)).Single(r => r.Nombre == rol);
        var hash = hasher.HashPassword(usuario, contrasena);
        int id;
        if (motor.UsaPostgreSql)
        {
            if (await motor.Postgres.Usuarios.AnyAsync(u => u.NombreUsuario == usuario || u.Correo == correo, ct))
                return null;

            // El disparador exige un actor existente incluso para el primer INSERT.
            var actor = await motor.Postgres.Usuarios
                .Where(u => u.Estatus == MotorDeDatos.Activo && (u.CreadoPor == null ||
                    (u.RolAsignado.Estatus == MotorDeDatos.Activo &&
                        u.RolAsignado.Nombre == Administrador)))
                .OrderBy(u => u.CreadoPor == null ? 0 : 1).ThenBy(u => u.IdUsuario)
                .Select(u => (int?)u.IdUsuario).FirstOrDefaultAsync(ct);
            if (actor is null)
                throw new RegistroSinAuditoriaException();
            await motor.ConfigurarAuditoria(actor.Value, ct);

            var cuenta = new Postgre.Usuarios { NombreUsuario = usuario, NombreCompleto = nombre, Correo = correo, ContrasenaHash = hash, IdRol = rolAsignado.Id };
            db.Add(cuenta);
            try
            {
                await db.SaveChangesAsync(ct);
            }
            catch (DbUpdateException ex) when (ex.GetBaseException() is PostgresException
                {
                    SqlState: PostgresErrorCodes.UniqueViolation,
                    ConstraintName: "Usuarios_NombreUsuario_key" or "Usuarios_Correo_key"
                })
            {
                return null;
            }
            id = cuenta.IdUsuario;
            if (perfil is not null)
            {
                await motor.ConfigurarAuditoria(id, ct);
                db.Add(new Postgre.Pasajeros { IdUsuario = id, Nombres = perfil.Nombres,
                    Apellidos = perfil.Apellidos, Correo = correo, CreadoPor = id });
            }
        }
        else
        {
            if (await motor.Sql.Usuarios.AnyAsync(u => u.NombreUsuario == usuario || u.Correo == correo, ct))
                return null;

            var cuenta = new Sql.Usuarios { NombreUsuario = usuario, NombreCompleto = nombre, Correo = correo, ContrasenaHash = hash, IdRol = rolAsignado.Id };
            db.Add(cuenta);
            await db.SaveChangesAsync(ct);
            id = cuenta.IdUsuario;
            if (perfil is not null)
                db.Add(new Sql.Pasajeros { IdUsuario = id, Nombres = perfil.Nombres,
                    Apellidos = perfil.Apellidos, Correo = correo, CreadoPor = id });
        }
        await db.SaveChangesAsync(ct);
        var registrada = await Buscar(id, ct);
        if (registrada?.Rol != rol)
            throw new InvalidOperationException("No se pudo recuperar la cuenta con su rol asignado.");
        await transaccion.CommitAsync(ct);
        return registrada;
    }

    private static string? RolWeb(string? rol) => rol is Administrador or Cliente ? rol : null;

    public ClaimsPrincipal Principal(Cuenta cuenta)
    {
        List<Claim> claims =
        [
            new(ClaimTypes.NameIdentifier, cuenta.Id.ToString()),
            new(ClaimTypes.Name, cuenta.Nombre),
            new(ClaimMotor, motor.Actual),
            new("CuentaModificada", cuenta.Modificada?.Ticks.ToString() ?? "")
        ];
        if (RolWeb(cuenta.Rol) is { } rol)
            claims.Add(new(ClaimTypes.Role, rol));
        return new ClaimsPrincipal(new ClaimsIdentity(claims, CookieAuthenticationDefaults.AuthenticationScheme));
    }
}

internal sealed class RegistroSinAuditoriaException()
    : InvalidOperationException("Falta un usuario activo que pueda auditar el registro en PostgreSQL.")
{
}

public sealed class ValidarSesion(MotorDeDatos motor, Acceso acceso) : CookieAuthenticationEvents
{
    public override async Task ValidatePrincipal(CookieValidatePrincipalContext context)
    {
        var principal = context.Principal!;
        if (principal.FindFirstValue(Acceso.ClaimMotor) != motor.Actual ||
            !int.TryParse(principal.FindFirstValue(ClaimTypes.NameIdentifier), out var id))
        {
            context.RejectPrincipal();
            return;
        }

        var cuenta = await acceso.Buscar(id, context.HttpContext.RequestAborted);
        if (cuenta is null || (cuenta.Modificada?.Ticks.ToString() ?? "") != principal.FindFirstValue("CuentaModificada"))
        {
            context.RejectPrincipal();
            return;
        }

        var actualizado = acceso.Principal(cuenta);
        if (!actualizado.HasClaim(c => c.Type == ClaimTypes.Role && principal.IsInRole(c.Value)))
        {
            context.RejectPrincipal();
            return;
        }

        context.ReplacePrincipal(actualizado);
    }
}


