using Aeropuerto.Servicios;
using Microsoft.EntityFrameworkCore;

namespace Aeropuerto.Controllers.Administracion;

internal sealed class ZonasDeTabla(MotorDeDatos motor, string tabla)
{
    private const string Aeropuerto = "IdAeropuertoNavigation";
    private const string Terminal = "IdTerminalNavigation." + Aeropuerto;
    private const string Origen = "IdAeropuertoOrigenNavigation";
    private const string Destino = "IdAeropuertoDestinoNavigation";
    private const string Vuelo = "IdVueloNavigation." + Origen;
    private const string VentaBoleto = "IdVentaBoletoNavigation." + Vuelo;

    private readonly string[] rutas = tabla switch
    {
        "Vuelos" => [Origen, Destino],
        "AsignacionesDePuertas" => ["IdPuertaNavigation.IdSalaNavigation." + Terminal],
        "Boletos" => [VentaBoleto],
        "CheckIns" => ["IdBoletoNavigation." + VentaBoleto],
        "Llamadas" => ["IdTelefonoNavigation." + Terminal],
        "RegistrosDeAccesos" => ["IdZonaRestringidaNavigation." + Aeropuerto],
        "ReservasDeEstacionamientos" => ["IdTarifaEstacionamientoNavigation.IdEstacionamientoNavigation." + Aeropuerto],
        "ServiciosDeTransportes" => ["IdRutaTransporteNavigation." + Aeropuerto],
        "SesionesDeInternet" => ["IdPuntoAccesoNavigation." + Terminal],
        "Tripulaciones" => [Vuelo],
        "UsosDeEstacionamientos" => ["IdEstacionamientoNavigation." + Aeropuerto],
        _ => []
    };

    private Dictionary<string, string>? escalas;
    private ILookup<int, string>? horarios;

    internal IQueryable<T> Incluir<T>(IQueryable<T> consulta) where T : class
    {
        foreach (var ruta in rutas)
            consulta = consulta.Include(ruta);
        return consulta;
    }

    internal async Task CargarCatalogos(CancellationToken ct)
    {
        // Una escala publicada identifica su aeropuerto con el código IATA.
        if (tabla == "Escalas" && escalas is null)
        {
            var aeropuertos = motor.UsaPostgreSql
                ? await motor.Postgres.Aeropuertos.Select(a => new { a.CodigoIATA, a.ZonaHoraria }).ToArrayAsync(ct)
                : await motor.Sql.Aeropuertos.Select(a => new { a.CodigoIATA, a.ZonaHoraria }).ToArrayAsync(ct);
            escalas = aeropuertos.GroupBy(a => a.CodigoIATA.Trim(), StringComparer.OrdinalIgnoreCase)
                .ToDictionary(g => g.Key, g => g.First().ZonaHoraria, StringComparer.OrdinalIgnoreCase);
        }

        if (tabla == "Horarios" && horarios is null)
        {
            var empleados = motor.UsaPostgreSql
                ? await motor.Postgres.Empleados.Select(e => new { e.IdHorario, e.IdAeropuertoNavigation.ZonaHoraria })
                    .Distinct().ToArrayAsync(ct)
                : await motor.Sql.Empleados.Select(e => new { e.IdHorario, e.IdAeropuertoNavigation.ZonaHoraria })
                    .Distinct().ToArrayAsync(ct);
            horarios = empleados.ToLookup(e => e.IdHorario, e => e.ZonaHoraria);
        }
    }

    internal string DeFecha(string campo, object fila)
    {
        if (campo is "FechaCreacion" or "FechaModificacion" or "FechaEliminacion")
            return HorasDelPortal.General;

        if (tabla == "Escalas")
        {
            var lugar = Leer(fila, "Lugar") as string;
            return lugar is not null && escalas?.TryGetValue(lugar.Trim(), out var zona) == true
                ? zona : HorasDelPortal.General;
        }

        if (rutas.Length == 0)
            return HorasDelPortal.General;

        var ruta = rutas[tabla == "Vuelos" && campo.StartsWith("Llegada", StringComparison.Ordinal) ? 1 : 0];
        object? relacionado = fila;
        foreach (var propiedad in ruta.Split('.'))
            relacionado = relacionado is null ? null : Leer(relacionado, propiedad);
        return relacionado is not null && Leer(relacionado, "ZonaHoraria") is string zonaAeropuerto
            ? zonaAeropuerto : HorasDelPortal.General;
    }

    internal string DeHorario(object? fila)
    {
        if (fila is null || Leer(fila, "IdHorario") is not int id || horarios is null)
            return HorasDelPortal.General;

        var zonas = horarios[id].Select(HorasDelPortal.Nombre).Distinct().Order().ToArray();
        return zonas.Length == 0 ? HorasDelPortal.General : string.Join(" / ", zonas);
    }

    private static object? Leer(object fila, string propiedad) => fila.GetType().GetProperty(propiedad)?.GetValue(fila);
}
