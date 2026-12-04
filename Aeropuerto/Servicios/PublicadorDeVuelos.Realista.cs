using System.Data;
using Aeropuerto.Models;
using Microsoft.EntityFrameworkCore;

namespace Aeropuerto.Servicios;

public sealed partial class PublicadorDeVuelos
{
    private const string CodigoOperadorRealista = "ZRY";
    private const string NombreOperadorRealista = "AeroRuta Programado";
    private const string PrefijoRealista = "ARF";
    private sealed record OperadorRealista(int Id, int Autor, string Nombre, bool Estatus);
    private sealed record RutaRealista(string Origen, string Destino, int HoraLocal);
    private static readonly RutaRealista[] RutasRealistas =
    [
        new("MEX", "MTY", 7), new("MEX", "GDL", 8), new("MEX", "CUN", 8),
        new("GDL", "LAX", 8), new("MEX", "JFK", 8), new("MEX", "YYZ", 9),
        new("LAX", "YVR", 8), new("MEX", "YVR", 9), new("CUN", "JFK", 9),
        new("MEX", "MAD", 17), new("MEX", "LHR", 19), new("MAD", "BCN", 8),
        new("LHR", "MAN", 8), new("LAX", "HND", 11), new("YVR", "NRT", 12)
    ];

    internal async Task<Resultado?> PrepararRealista(CancellationToken ct)
    {
        var usuario = await UsuarioDelCalendario(ct);
        return usuario == 0 ? null : await PublicarRedRealista(usuario, preparar: true, ct);
    }

    private Task<OperadorRealista?> LeerOperadorRealista(CancellationToken ct) => motor.UsaPostgreSql
        ? motor.Postgres.Aerolineas.AsNoTracking().Where(a => a.CodigoICAO == CodigoOperadorRealista)
            .Select(a => new OperadorRealista(a.IdAerolinea, a.CreadoPor, a.Nombre, a.Estatus)).SingleOrDefaultAsync(ct)
        : motor.Sql.Aerolineas.AsNoTracking().Where(a => a.CodigoICAO == CodigoOperadorRealista)
            .Select(a => new OperadorRealista(a.IdAerolinea, a.CreadoPor, a.Nombre, a.Estatus)).SingleOrDefaultAsync(ct);

    private Task<int> UsuarioDelCalendario(CancellationToken ct, int? operador = null, bool soloRaiz = false) => motor.UsaPostgreSql
        ? motor.Postgres.Usuarios.Where(u => u.Estatus == Activo && (u.CreadoPor == null ||
                (!soloRaiz && (operador == null || u.IdUsuario == operador) && u.RolAsignado.Estatus == Activo &&
                    u.RolAsignado.Nombre == Acceso.Administrador)))
            .OrderBy(u => u.CreadoPor == null ? 0 : 1).ThenBy(u => u.IdUsuario).Select(u => u.IdUsuario).FirstOrDefaultAsync(ct)
        : motor.Sql.Usuarios.Where(u => u.Estatus == Activo && (u.CreadoPor == null ||
                (!soloRaiz && (operador == null || u.IdUsuario == operador) && u.RolAsignado.Estatus == Activo &&
                    u.RolAsignado.Nombre == Acceso.Administrador)))
            .OrderBy(u => u.CreadoPor == null ? 0 : 1).ThenBy(u => u.IdUsuario).Select(u => u.IdUsuario).FirstOrDefaultAsync(ct);

    private async Task<Resultado> PublicarRedRealista(int usuario, bool preparar, CancellationToken ct)
    {
        var db = motor.Base;
        var ahora = MotorDeDatos.Ahora;
        if (preparar)
            db.Database.SetCommandTimeout(120);
        var hoy = CalendarioDeVuelos.Hoy;
        var fin = CalendarioDeVuelos.UltimaFecha(hoy);
        var desde = hoy.AddDays(-3).ToDateTime(TimeOnly.MinValue);
        var hasta = fin.AddDays(5).ToDateTime(TimeOnly.MinValue);

        await using var tx = await db.Database.BeginTransactionAsync(IsolationLevel.Serializable, ct);
        await motor.ConfigurarAuditoria(usuario, ct);
        var operador = await LeerOperadorRealista(ct);
        var aerolinea = operador is null && preparar ? await CrearOperadorRealista(usuario, ct) :
            operador is { Estatus: Activo, Nombre: NombreOperadorRealista } ? operador.Id :
                throw new InvalidOperationException("El código ICAO de AeroRuta Programado está ocupado o inactivo.");
        var aeropuertos = await CatalogoDeAeropuertos(preparar, usuario, ahora, ct);
        var moneda = motor.UsaPostgreSql
            ? await motor.Postgres.Monedas.Where(m => m.Estatus == Activo && m.CodigoISO3 == "MXN").Select(m => m.IdMoneda).FirstOrDefaultAsync(ct)
            : await motor.Sql.Monedas.Where(m => m.Estatus == Activo && m.CodigoISO3 == "MXN").Select(m => m.IdMoneda).FirstOrDefaultAsync(ct);
        if (moneda == 0)
            throw new InvalidOperationException("El catálogo necesita una moneda MXN activa.");

        var guardados = motor.UsaPostgreSql
            ? await motor.Postgres.Vuelos.AsNoTracking()
                .Where(v => v.IdAerolinea == aerolinea && v.SalidaProgramada >= desde && v.SalidaProgramada < hasta)
                .Select(v => new { Codigo = v.NumeroVuelo, Salida = v.SalidaProgramada, v.Estatus }).ToArrayAsync(ct)
            : await motor.Sql.Vuelos.AsNoTracking()
                .Where(v => v.IdAerolinea == aerolinea && v.SalidaProgramada >= desde && v.SalidaProgramada < hasta)
                .Select(v => new { Codigo = v.NumeroVuelo, Salida = v.SalidaProgramada, v.Estatus }).ToArrayAsync(ct);
        var existentes = guardados.ToDictionary(v => (v.Codigo, v.Salida), v => v.Estatus);
        var dias = new HashSet<DateOnly>();
        var nuevos = new List<VueloPublicado>();

        foreach (var ruta in RutasRealistas)
        {
            if (!aeropuertos.TryGetValue(ruta.Origen, out var origen) || !aeropuertos.TryGetValue(ruta.Destino, out var destino) ||
                !VuelosBajoDemanda.TryDistancia(origen, destino, out var distancia))
                throw new InvalidOperationException($"Falta el aeropuerto activo de la ruta {ruta.Origen}–{ruta.Destino}.");

            var largo = distancia >= 5500;
            var bloque = TimeSpan.FromMinutes(5 * Math.Ceiling((40 + distancia * 60 / (largo ? 845 : 780)) / 5));
            var giro = TimeSpan.FromMinutes(largo ? 110 : 65);
            var rotacion = 2 * (bloque + giro);
            var segundaSalida = rotacion <= TimeSpan.FromHours(8);
            var dosAviones = rotacion >= TimeSpan.FromHours(22);
            var primero = await AvionRealista(ruta, 1, largo, preparar, usuario, ct);
            var segundo = dosAviones ? await AvionRealista(ruta, 2, largo, preparar, usuario, ct) : primero;

            for (var fecha = hoy.AddDays(-2); fecha <= fin.AddDays(2); fecha = fecha.AddDays(1))
            {
                var local = fecha.ToDateTime(new TimeOnly(ruta.HoraLocal, 15));
                var salida = DateTime.SpecifyKind(TimeZoneInfo.ConvertTimeToUtc(local, CompraDeVuelos.Zona(origen.Zona)), DateTimeKind.Unspecified);
                var avion = fecha.DayNumber % 2 == 0 ? primero : segundo;
                AgendarRotacion(salida, avion, 1);
                if (segundaSalida)
                    AgendarRotacion(salida.AddHours(9), avion, 2);

                void AgendarRotacion(DateTime ida, int idAvion, int frecuencia)
                {
                    if (ida > ahora)
                        AgendarTramo(origen, destino, ida, idAvion, frecuencia);
                    var regreso = ida + bloque + giro;
                    if (regreso > ahora)
                        AgendarTramo(destino, origen, regreso, idAvion, frecuencia);
                }
            }

            void AgendarTramo(AeropuertoDeViaje desdeAeropuerto, AeropuertoDeViaje haciaAeropuerto, DateTime salida, int avion, int frecuencia)
            {
                var codigo = PrefijoRealista + desdeAeropuerto.Codigo + haciaAeropuerto.Codigo + frecuencia;
                var local = CompraDeVuelos.HoraLocal(salida, desdeAeropuerto.Zona);
                if (!existentes.TryGetValue((codigo, salida), out var estatus))
                {
                    var baseMxn = 580m + (decimal)distancia * (largo ? 0.88m : 0.71m);
                    var economia = new TarifaBase("Básica", baseMxn, moneda, 2, "Artículo personal de hasta 10 kg.");
                    var regular = new TarifaBase("Clásica", baseMxn * 1.29m, moneda, 2, "Artículo personal y una maleta documentada de hasta 23 kg.");
                    var flexible = new TarifaBase("Flexible", baseMxn * 1.53m, moneda, 2, "Incluye maleta documentada y permite cambios sujetos a diferencia tarifaria.");
                    nuevos.Add(new VueloPublicado(codigo, aerolinea, desdeAeropuerto.Id, haciaAeropuerto.Id, avion, salida,
                        salida + bloque, PrepararTarifas([economia, regular, flexible], local, frecuencia == 2 ? 1.13m : 1m)));
                    estatus = Activo;
                }
                if (estatus == Activo)
                    dias.Add(DateOnly.FromDateTime(local));
            }
        }

        var (vuelos, tarifas) = (0, 0);
        foreach (var lote in nuevos.Chunk(256))
        {
            var (insertados, nuevasTarifas, _) = await Insertar(lote, usuario, ct);
            vuelos += insertados;
            tarifas += nuevasTarifas;
        }
        if (preparar)
            await RetirarHorariosDeEjemplo(usuario, ahora, ct);

        await tx.CommitAsync(ct);
        return new Resultado(vuelos, tarifas, 0, dias.Count(d => d > hoy && d <= fin), RutasRealistas.Length);
    }
}
