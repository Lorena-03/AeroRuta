using System.Collections;
using System.ComponentModel;
using System.Data.Common;
using System.Globalization;
using System.Linq.Expressions;
using System.Text.RegularExpressions;
using Aeropuerto.Models;
using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata;
using Pg = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Controllers.Administracion;

[Authorize(Roles = Acceso.Administrador)]
[Route("Administracion/[controller]/[action]")]
public abstract class TablaController<TSql, TPg>(MotorDeDatos motor, IPasswordHasher<string> hasher) : Controller
    where TSql : class, new()
    where TPg : class, new()
{
    private const int Tamano = 30;
    private const string Hash = "ContrasenaHash";
    private const string Estatus = "Estatus";
    private const string BajaLogica = "BajaLogica";
    private readonly DbContext db = motor.Base;
    private ZonasDeTabla? zonas;

    private Type Tipo => motor.UsaPostgreSql ? typeof(TPg) : typeof(TSql);
    private IEntityType Tabla => db.Model.FindEntityType(Tipo)!;
    private IProperty Clave => Tabla.FindPrimaryKey()!.Properties.Single();
    private string Nombre => Tipo.Name;
    private ZonasDeTabla Zonas => zonas ??= new ZonasDeTabla(motor, Nombre);
    private bool EsTablaDeRoles => Tipo == typeof(Sql.Roles) || Tipo == typeof(Pg.Roles);
    private bool EsTablaDeUsuarios => Tipo == typeof(Sql.Usuarios) || Tipo == typeof(Pg.Usuarios);
    private const string IdRol = nameof(Sql.Usuarios.IdRol);

    [HttpGet]
    public Task<IActionResult> Index(int pagina, int? id, CancellationToken ct) => motor.UsaPostgreSql
        ? Listar(motor.Postgres.Set<TPg>(), pagina, id, ct)
        : Listar(motor.Sql.Set<TSql>(), pagina, id, ct);

    private async Task<IActionResult> Listar<T>(DbSet<T> set, int pagina, int? id, CancellationToken ct) where T : class
    {
        var columnas = Tabla.GetProperties().Where(p => p != Clave && p.Name != Hash && p.Name != Estatus && p.Name != BajaLogica &&
                (!EsTablaDeUsuarios || p.Name != IdRol) && !Auditoria(p.Name))
            .OrderBy(p => p.Name.StartsWith("Id", StringComparison.Ordinal)).Take(5);
        if (EsTablaDeUsuarios)
            columnas = columnas.Prepend(Tabla.FindProperty(IdRol)!);
        var propiedades = columnas.Prepend(Clave).Append(Tabla.FindProperty(Estatus)!).ToArray();
        var consulta = set.AsNoTracking();
        if (EsTablaDeUsuarios)
            consulta = consulta.Where(fila => !Acceso.CuentasDeCarga.Contains(EF.Property<string>(fila, nameof(Sql.Usuarios.NombreUsuario))));
        if (EsTablaDeRoles)
            consulta = consulta.Where(fila => EF.Property<bool>(fila, Estatus) == MotorDeDatos.Activo);
        var clave = Clave.Name;
        if (id is int buscado)
            consulta = consulta.Where(fila => EF.Property<int>(fila, clave) == buscado);
        var total = await consulta.CountAsync(ct);
        pagina = Math.Clamp(pagina, 1, Math.Max(1, (int)Math.Ceiling(total / (double)Tamano)));
        var parametro = Expression.Parameter(typeof(T), "fila");
        var orden = Expression.Lambda<Func<T, int>>(Expression.Property(parametro, Clave.Name), parametro);
        if (propiedades.Any(p => p.ClrType == typeof(DateTime) || p.ClrType == typeof(DateTime?) || p.ClrType == typeof(TimeOnly)))
        {
            consulta = Zonas.Incluir(consulta);
            await Zonas.CargarCatalogos(ct);
        }
        var registros = await consulta.OrderBy(orden).Skip((pagina - 1) * Tamano).Take(Tamano).ToListAsync(ct);
        return View("~/Views/Tablas/Index.cshtml", new ListaDeTabla(Nombre, propiedades.Select(p => Etiqueta(p.Name)).ToArray(),
            registros.Select(r => new FilaDeTabla(Valor(Clave, r), propiedades.Select(p => Mostrar(p, r)).ToArray(),
                Activo(r), EnBaja(r))).ToArray(),
            pagina, total, Tamano, motor.Etiqueta, id));
    }

    [HttpGet]
    public IActionResult Create() => EsTablaDeRoles
        ? RedirectToAction(nameof(Index), "UsuariosAdmin")
        : View("~/Views/Tablas/Create.cshtml", Formulario(null, editable: true));

    [HttpPost]
    public Task<IActionResult> Create([FromForm(Name = "motor")] string? motorEnviado, CancellationToken ct) =>
        EsTablaDeRoles ? Task.FromResult<IActionResult>(RedirigirRoles()) : Guardar(null, motorEnviado, ct);

    [HttpGet("{id:int}")]
    public async Task<IActionResult> Edit(int id, CancellationToken ct) =>
        await Buscar(id, ct) is { } registro
            ? View("~/Views/Tablas/Edit.cshtml", await FormularioEditable(registro, ct))
            : NotFound();

    [HttpPost("{id:int}")]
    public Task<IActionResult> Edit(int id, [FromForm(Name = "motor")] string? motorEnviado, CancellationToken ct) =>
        Guardar(id, motorEnviado, ct);

    [HttpGet("{id:int}")]
    public async Task<IActionResult> Details(int id, CancellationToken ct) =>
        await BuscarConZonas(id, ct) is { } registro ? View("~/Views/Tablas/Details.cshtml", Formulario(registro, editable: false)) : NotFound();

    [HttpGet("{id:int}")]
    public async Task<IActionResult> Delete(int id, CancellationToken ct) =>
        EsTablaDeRoles ? RedirigirRoles() :
            await BuscarConZonas(id, ct) is { } registro ? View("~/Views/Tablas/Delete.cshtml", Formulario(registro, editable: false)) : NotFound();

    [HttpPost("{id:int}")]
    public async Task<IActionResult> Delete(int id, [FromForm(Name = "motor")] string? motorEnviado, CancellationToken ct)
    {
        if (motorEnviado != motor.Actual)
            return ConflictoDeMotor();
        if (EsTablaDeRoles)
            return RedirigirRoles();
        if (await BuscarConZonas(id, ct) is not { } registro)
            return NotFound();

        if (Activo(registro))
        {
            var confirmacion = Formulario(registro, editable: false);
            CambiarEstatus(registro, MotorDeDatos.Inactivo);
            Auditar(registro, modificando: true);
            if (!await Persistir(registro, ct))
                return View("~/Views/Tablas/Delete.cshtml", confirmacion);
            TempData["Aviso"] = $"Registro {id} guardado con estatus 0 en {motor.Etiqueta}.";
        }
        return RedirectToAction(nameof(Details), new { id });
    }

    [HttpPost("{id:int}")]
    public async Task<IActionResult> Reactivar(int id, [FromForm(Name = "motor")] string? motorEnviado, CancellationToken ct)
    {
        if (motorEnviado != motor.Actual)
            return ConflictoDeMotor();
        if (EsTablaDeRoles)
            return RedirigirRoles();
        if (await BuscarConZonas(id, ct) is not { } registro)
            return NotFound();

        var detalles = Formulario(registro, editable: false);
        if (!detalles.Estatus && !detalles.BajaLogica)
        {
            CambiarEstatus(registro, MotorDeDatos.Activo);
            Auditar(registro, modificando: true);
            if (!await Persistir(registro, ct))
                return View("~/Views/Tablas/Details.cshtml", detalles);
            TempData["Aviso"] = $"Registro {id} reactivado en {motor.Etiqueta}.";
        }
        return RedirectToAction(nameof(Details), new { id });
    }

    private async Task<IActionResult> Guardar(int? id, string? motorEnviado, CancellationToken ct)
    {
        if (motorEnviado != motor.Actual)
            return ConflictoDeMotor();

        var registro = id is int llave ? await Buscar(llave, ct) : Activator.CreateInstance(Tipo);
        if (registro is null)
            return NotFound();

        var form = await Request.ReadFormAsync(ct);
        var permiteReactivar = id.HasValue && !Activo(registro) && !EnBaja(registro);
        var roles = EsTablaDeUsuarios ? await Acceso.RolesDisponibles(motor, ct) : [];
        var propiedades = Editables(permiteReactivar, alta: !id.HasValue).ToArray();
        foreach (var propiedad in propiedades)
        {
            var nombre = propiedad.Name;
            var entrada = form["campo." + nombre].ToString();
            if (nombre == Hash)
            {
                if (entrada.Length == 0 && id.HasValue)
                    continue;
                if (entrada.Length is < 10 or > 128)
                    ModelState.AddModelError(nombre, "Escribe una contraseña de 10 a 128 caracteres.");
                else
                    Asignar(registro, nombre, hasher.HashPassword("", entrada));
            }
            else if (EsTablaDeUsuarios && nombre == IdRol)
            {
                if (!int.TryParse(entrada, out var rol) || !roles.Any(r => r.Id == rol))
                    ModelState.AddModelError(nombre, "Elige un rol disponible.");
                else if (id == Acceso.Id(User) && entrada != Valor(propiedad, registro))
                    ModelState.AddModelError(nombre, "Otro administrador debe cambiar el rol de tu propia cuenta.");
                else
                    Asignar(registro, nombre, rol);
            }
            else if (nombre == Estatus)
            {
                if (entrada is "1" or "0")
                    CambiarEstatus(registro, entrada == "1" ? MotorDeDatos.Activo : MotorDeDatos.Inactivo);
                else
                    ModelState.AddModelError(nombre, "Elige un estatus válido.");
            }
            else if (Convertir(propiedad, entrada, id.HasValue, out var valor))
            {
                if (valor != null || id.HasValue || propiedad.ValueGenerated == ValueGenerated.Never)
                    Asignar(registro, nombre, valor);
            }
        }

        if (ModelState.IsValid)
        {
            Auditar(registro, id.HasValue);
            if (!id.HasValue)
            {
                if (EsTablaDeUsuarios)
                    Asignar(registro, IdRol, roles.Single(r => r.Nombre == Acceso.Cliente).Id);
                db.Add(registro);
            }
            if (await Persistir(registro, ct))
            {
                var guardado = Valor(Clave, registro);
                TempData["Aviso"] = $"Registro {guardado} guardado en {motor.Etiqueta}.";
                return RedirectToAction(nameof(Details), new { id = guardado });
            }
        }

        await Zonas.CargarCatalogos(ct);
        return View(id.HasValue ? "~/Views/Tablas/Edit.cshtml" : "~/Views/Tablas/Create.cshtml",
            Formulario(registro, editable: true, captura: form, alta: !id.HasValue, permiteReactivar: permiteReactivar) with { Roles = roles });
    }

    private async Task<bool> Persistir(object registro, CancellationToken ct)
    {
        var estatusEsperado = Activo(registro);
        try
        {
            await using var transaccion = await db.Database.BeginTransactionAsync(ct);
            await motor.ConfigurarAuditoria(Acceso.Id(User), ct);
            await db.SaveChangesAsync(ct);
            var guardado = await db.Entry(registro).GetDatabaseValuesAsync(ct);
            if (guardado is null || !Equals(guardado[Estatus], estatusEsperado))
            {
                ModelState.AddModelError("", "La base devolvió un registro o estatus distinto del esperado. Se revirtió el cambio.");
                return false;
            }
            await transaccion.CommitAsync(ct);
            return true;
        }
        catch (Exception ex) when (ex is DbUpdateException or DbException)
        {
            HttpContext.RequestServices.GetRequiredService<ILoggerFactory>().CreateLogger(nameof(TablaController<TSql, TPg>))
                .LogWarning("No se pudo guardar {Tabla} en {Motor}. Tipo {Tipo}", Nombre, motor.Actual, ex.GetBaseException().GetType().Name);
            ModelState.AddModelError("", "La base rechazó el cambio. Revisa los valores, las claves relacionadas y las reglas de la tabla.");
            return false;
        }
    }

    private IActionResult RedirigirRoles()
    {
        TempData["Aviso"] = "Cada usuario tiene una asignación de rol. Usa Cambiar rol en Usuarios.";
        return RedirectToAction(nameof(Index));
    }

    private IActionResult ConflictoDeMotor()
    {
        TempData["Aviso"] = "Cambió el motor de datos. Abre el formulario de nuevo.";
        return RedirectToAction(nameof(Index));
    }

    private async ValueTask<object?> Buscar(int id, CancellationToken ct)
    {
        return Visible(await db.FindAsync(Tipo, [id], ct));
    }

    private async Task<object?> BuscarConZonas(int id, CancellationToken ct)
    {
        var registro = motor.UsaPostgreSql
            ? await Consultar(motor.Postgres.Set<TPg>(), id, ct) as object
            : await Consultar(motor.Sql.Set<TSql>(), id, ct);
        await Zonas.CargarCatalogos(ct);
        return Visible(registro);
    }

    private Task<T?> Consultar<T>(DbSet<T> tabla, int id, CancellationToken ct) where T : class
    {
        var clave = Clave.Name;
        return Zonas.Incluir(tabla).SingleOrDefaultAsync(r => EF.Property<int>(r, clave) == id, ct);
    }

    private static object? Visible(object? registro) => registro switch
        {
            Sql.Usuarios usuario when Acceso.CuentasDeCarga.Contains(usuario.NombreUsuario) => null,
            Pg.Usuarios usuario when Acceso.CuentasDeCarga.Contains(usuario.NombreUsuario) => null,
            _ => registro
        };

    private async Task<RegistroDeTabla> FormularioEditable(object registro, CancellationToken ct)
    {
        await Zonas.CargarCatalogos(ct);
        var formulario = Formulario(registro, editable: true);
        return EsTablaDeUsuarios ? formulario with { Roles = await Acceso.RolesDisponibles(motor, ct) } : formulario;
    }

    private IEnumerable<IProperty> Editables(bool permiteReactivar, bool alta) => Tabla.GetProperties().Where(p =>
        p.PropertyInfo != null && p != Clave && !Auditoria(p.Name) && p.Name != BajaLogica &&
        (!EsTablaDeRoles || p.Name is not (nameof(Sql.Roles.Nombre) or Estatus)) &&
        (!EsTablaDeUsuarios || !alta || p.Name != IdRol) &&
        (permiteReactivar || p.Name != Estatus) &&
        p.ValueGenerated != ValueGenerated.OnAddOrUpdate);

    private RegistroDeTabla Formulario(object? registro, bool editable, IFormCollection? captura = null,
        bool alta = false, bool? permiteReactivar = null)
    {
        var existe = registro is not null && !alta;
        var propiedades = editable
            ? Editables(permiteReactivar ?? (existe && !Activo(registro) && !EnBaja(registro)), alta: !existe)
            : Tabla.GetProperties().Where(p => p.Name != Hash && p.Name != BajaLogica);
        var campos = propiedades.Select(p =>
        {
            var fkey = p.GetContainingForeignKeys().FirstOrDefault();
            var tipo = TipoDeCampo(p);
            var valor = p.Name == Hash ? "" : captura?["campo." + p.Name].ToString()
                ?? (!editable || p.Name == Estatus ? Mostrar(p, registro) : Valor(p, registro));
            var zona = editable ? tipo == "datetime-local" ? "UTC" : tipo == "time" ? Zonas.DeHorario(registro) : null
                : null;
            return new CampoDeTabla(p.Name, Etiqueta(p.Name), tipo, valor,
                !p.IsNullable && (p.Name == Hash ? !existe : existe || p.ValueGenerated == ValueGenerated.Never),
                p.Name == Hash ? 128 : p.GetMaxLength(), fkey?.PrincipalEntityType.ClrType.Name, zona);
        }).ToArray();
        return new RegistroDeTabla(Nombre, existe ? Valor(Clave, registro) : null, campos, motor.Actual,
            Activo(registro), EnBaja(registro));
    }

    private bool Convertir(IProperty propiedad, string entrada, bool modificando, out object? valor)
    {
        var tipo = Nullable.GetUnderlyingType(propiedad.ClrType) ?? propiedad.ClrType;
        var etiqueta = Etiqueta(propiedad.Name);
        valor = null;
        if (string.IsNullOrWhiteSpace(entrada))
        {
            if (propiedad.IsNullable || (!modificando && propiedad.ValueGenerated == ValueGenerated.OnAdd))
                return true;
            ModelState.AddModelError(propiedad.Name, $"Escribe un valor para {etiqueta}.");
            return false;
        }

        if (propiedad.GetMaxLength() is int maximo && entrada.Length > maximo)
        {
            ModelState.AddModelError(propiedad.Name, $"{etiqueta} admite hasta {maximo} caracteres.");
            return false;
        }

        try
        {
            valor = tipo == typeof(DateTime)
                ? DateTime.SpecifyKind(DateTime.Parse(entrada, CultureInfo.InvariantCulture), DateTimeKind.Unspecified)
                : tipo == typeof(BitArray)
                    ? LeerBits(entrada)
                    : TypeDescriptor.GetConverter(tipo).ConvertFromInvariantString(entrada.Trim());
            return true;
        }
        catch (Exception ex) when (ex is FormatException or ArgumentException or OverflowException or NotSupportedException)
        {
            ModelState.AddModelError(propiedad.Name, $"Revisa el formato de {etiqueta}.");
            return false;
        }
    }

    private static BitArray LeerBits(string entrada)
    {
        if (entrada.Any(c => c is not ('1' or '0')))
            throw new FormatException();
        return new BitArray(entrada.Select(c => c == '1').ToArray());
    }

    private bool Activo(object? fila) => fila is not null && Tabla.FindProperty(Estatus)!.PropertyInfo!.GetValue(fila) is true;

    private bool EnBaja(object? fila) => fila is not null && Tabla.FindProperty(BajaLogica)!.PropertyInfo!.GetValue(fila) is true;

    private void CambiarEstatus(object fila, bool estado)
    {
        if (Activo(fila) == estado)
            return;
        Asignar(fila, Estatus, estado);
        var inactivo = estado == MotorDeDatos.Inactivo;
        Asignar(fila, "EliminadoPor", inactivo ? Acceso.Id(User) : null);
        Asignar(fila, "FechaEliminacion", inactivo ? MotorDeDatos.Ahora : null);
    }

    private void Auditar(object fila, bool modificando)
    {
        Asignar(fila, modificando ? "ModificadoPor" : "CreadoPor", Acceso.Id(User));
        Asignar(fila, modificando ? "FechaModificacion" : "FechaCreacion", MotorDeDatos.Ahora);
        if (!modificando)
            Asignar(fila, Estatus, MotorDeDatos.Activo);
    }

    private void Asignar(object fila, string propiedad, object? valor) =>
        Tabla.FindProperty(propiedad)?.PropertyInfo?.SetValue(fila, valor);

    private static bool Auditoria(string nombre) => nombre is
        "CreadoPor" or "FechaCreacion" or "ModificadoPor" or "FechaModificacion" or "EliminadoPor" or "FechaEliminacion";

    private string Mostrar(IProperty propiedad, object? fila)
    {
        if (fila is null)
            return "";
        var valor = propiedad.PropertyInfo?.GetValue(fila);
        if (propiedad.Name == Estatus)
            return Equals(valor, MotorDeDatos.Activo) ? "1" : "0";

        return valor switch
        {
            DateTime instante => HorasDelPortal.Mostrar(instante, Zonas.DeFecha(propiedad.Name, fila)),
            TimeOnly hora => $"{hora.ToString("HH:mm:ss.FFFFFFF", CultureInfo.InvariantCulture)} · {Zonas.DeHorario(fila)}",
            _ => Valor(propiedad, fila)
        };
    }

    private static string Valor(IProperty propiedad, object? fila)
    {
        if (fila is null)
            return "";
        return propiedad.PropertyInfo?.GetValue(fila) switch
        {
            null => "",
            DateOnly fecha => fecha.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture),
            DateTime instante => instante.ToString("yyyy-MM-dd'T'HH:mm:ss.FFFFFFF", CultureInfo.InvariantCulture),
            TimeOnly hora => hora.ToString("HH:mm:ss.FFFFFFF", CultureInfo.InvariantCulture),
            BitArray bits => string.Concat(bits.Cast<bool>().Select(bit => bit ? "1" : "0")),
            bool bandera => bandera ? "true" : "false",
            IFormattable valor => valor.ToString(null, CultureInfo.InvariantCulture),
            object valor => valor.ToString() ?? ""
        };
    }

    private string TipoDeCampo(IProperty propiedad)
    {
        if (EsTablaDeUsuarios && propiedad.Name == IdRol)
            return "rol";
        if (propiedad.Name == Hash)
            return "password";

        var tipo = Nullable.GetUnderlyingType(propiedad.ClrType) ?? propiedad.ClrType;
        return Type.GetTypeCode(tipo) switch
        {
            TypeCode.DateTime => "datetime-local",
            TypeCode.Boolean => "bool",
            TypeCode.Decimal or TypeCode.Int16 or TypeCode.Int32 or TypeCode.Byte => "number",
            _ when tipo == typeof(DateOnly) => "date",
            _ when tipo == typeof(TimeOnly) => "time",
            _ => "text"
        };
    }

    private static string Etiqueta(string nombre) => nombre == Hash ? "Contraseña" :
        Regex.Replace(nombre, "(?<=[a-z])(?=[A-Z])", " ");
}


