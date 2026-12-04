using System.Security.Cryptography;
using System.Text.Json;
using Aeropuerto.Models;
using Microsoft.AspNetCore.DataProtection;
using Microsoft.EntityFrameworkCore;

namespace Aeropuerto.Servicios;

public sealed partial class VuelosBajoDemanda(MotorDeDatos motor, CompraDeVuelos compra, IDataProtectionProvider proteccion)
{
    private const string Operador = "AeroRuta bajo demanda";
    private const string Matricula = "AERORUTA-WEB";
    private const string Moneda = "MXN";
    private const string PrefijoOpcion = "bd.";
    private const string Tarifa = "Flexible bajo demanda";
    private const bool Activo = MotorDeDatos.Activo;
    private const double DistanciaDeReferencia = 1600;
    private static readonly TimeSpan TiempoEnEscala = TimeSpan.FromMinutes(90);
    private readonly ITimeLimitedDataProtector selecciones = proteccion.CreateProtector("VueloBajoDemanda.v1").ToTimeLimitedDataProtector();

    private sealed record EscalaPlaneada(string Lugar, DateTime Llegada, DateTime Salida);
    private sealed record Plan(int Origen, int Destino, string NumeroBase, DateTime Salida, DateTime Llegada,
        decimal Precio, int Moneda, EscalaPlaneada? Escala, int? IdAerolinea = null);
    private sealed record Seleccion(string Motor, int Usuario, Plan Plan);
    private sealed record VueloExistente(int Id, string Codigo);

    public async Task<Oferta[]> Completar(Oferta[] programados, AeropuertoDeViaje origen, AeropuertoDeViaje destino,
        AeropuertoDeViaje[] aeropuertos, AerolineaDeViaje[] aerolineas, int? seleccionada,
        DateOnly fecha, int? hora, bool monedaComun, int usuario, CancellationToken ct)
    {
        if (origen.Id == destino.Id || fecha < CalendarioDeVuelos.Hoy || fecha > CalendarioDeVuelos.UltimaFecha(CalendarioDeVuelos.Hoy)
            || hora is < 0 or > 23)
            return programados;

        var distancia = TryDistancia(origen, destino, out var calculada) ? calculada : DistanciaDeReferencia;
        var horas = hora is int elegida ? new[] { elegida } : Enumerable.Range(0, 24);
        var ahora = MotorDeDatos.Ahora;
        var salidas = horas.Select(h => (Hora: h, Salida: SalidaUtc(fecha, h, origen.Zona, ahora)))
            .Where(h => h.Salida.HasValue).Select(h => (h.Hora, Salida: h.Salida!.Value)).ToArray();
        if (salidas.Length == 0)
            return programados;

        var moneda = motor.UsaPostgreSql
            ? await motor.Postgres.Monedas.Where(m => m.CodigoISO3 == Moneda && m.Estatus == Activo).Select(m => m.IdMoneda).FirstOrDefaultAsync(ct)
            : await motor.Sql.Monedas.Where(m => m.CodigoISO3 == Moneda && m.Estatus == Activo).Select(m => m.IdMoneda).FirstOrDefaultAsync(ct);
        if (moneda == 0)
            return programados;

        var escala = distancia >= 2500 ? EncontrarEscala(aeropuertos, origen, destino, distancia) : null;
        var programadosPorHora = programados.Where(o => !monedaComun || o.Moneda.Trim() == Moneda)
            .Select(o => (o.IdAerolinea, Hora: CompraDeVuelos.HoraLocal(o.Salida, origen.Zona).Hour)).ToArray();
        var resultado = new List<Oferta>(programados);
        if (seleccionada is null)
        {
            CompletarHorarios(null, todasLasHoras: true);
            foreach (var aerolinea in aerolineas)
                CompletarHorarios(aerolinea, todasLasHoras: false);
        }
        else if (aerolineas.FirstOrDefault(a => a.Id == seleccionada) is { } elegidaAerolinea)
        {
            CompletarHorarios(elegidaAerolinea, todasLasHoras: true);
        }
        return resultado.OrderBy(o => o.EsBajoDemanda).ThenBy(o => o.Salida).ThenBy(o => o.Llegada).ThenBy(o => o.Precio).ToArray();

        void CompletarHorarios(AerolineaDeViaje? aerolinea, bool todasLasHoras)
        {
            var ocupadas = programadosPorHora.Where(h => aerolinea is null || h.IdAerolinea == aerolinea.Id)
                .Select(h => h.Hora).ToHashSet();
            var disponibles = salidas.Where(h => !ocupadas.Contains(h.Hora));
            if (!todasLasHoras)
            {
                var franjasOcupadas = ocupadas.Select(h => h / 8).ToHashSet();
                disponibles = disponibles.GroupBy(h => h.Hora / 8).Where(g => !franjasOcupadas.Contains(g.Key))
                    .Select(g => g.MinBy(h => Math.Abs(h.Hora - (g.Key * 8 + 6))));
            }

            var factorAerolinea = aerolinea is null ? 1m : .94m + aerolinea.Codigo.Trim().Sum(c => c) % 7 * .03m;
            var factorDia = fecha.DayOfWeek is DayOfWeek.Friday or DayOfWeek.Saturday or DayOfWeek.Sunday ? 1.10m : 1m;
            foreach (var (horaLocal, salida) in disponibles)
            {
                var factorHora = horaLocal is >= 6 and < 10 or >= 17 and < 21 ? 1.08m : 1m;
                var precio = decimal.Round((520m + (decimal)distancia * 0.78m) * factorHora * factorDia * factorAerolinea, 2);
                var numero = FormattableString.Invariant($"{Oferta.PrefijoBajoDemanda}{origen.Codigo.Trim()}{destino.Codigo.Trim()}{horaLocal:00}");
                var directo = new Plan(origen.Id, destino.Id, numero + "D", salida, salida + Duracion(distancia),
                    precio, moneda, null, aerolinea?.Id);
                resultado.Add(Presentar(directo, origen, destino, aerolinea, usuario, proteger: true));

                if (!todasLasHoras || escala is not { } parada)
                    continue;
                var llegadaParada = salida + Duracion(parada.Primero);
                var salidaParada = llegadaParada + TiempoEnEscala;
                var plan = directo with
                {
                    NumeroBase = numero + "E",
                    Llegada = salidaParada + Duracion(parada.Segundo),
                    Precio = decimal.Round(precio * 0.94m, 2),
                    Escala = new EscalaPlaneada(parada.Codigo, llegadaParada, salidaParada)
                };
                resultado.Add(Presentar(plan, origen, destino, aerolinea, usuario, proteger: true));
            }
        }
    }

    public static bool EsSeleccion(string? opcion) => opcion?.StartsWith(PrefijoOpcion, StringComparison.Ordinal) == true;

    public async Task<(string Ida, string? Regreso)?> Preparar(string ida, string? regreso, int cantidad, int usuario, CancellationToken ct)
    {
        if (cantidad is < 1 or > 9)
            return null;
        var aeropuertos = await compra.Aeropuertos(ct);
        var aerolineas = await compra.Aerolineas(ct);
        var salida = await LeerOpcion(ida, aeropuertos, aerolineas, usuario, ct);
        var vuelta = regreso is null ? null : await LeerOpcion(regreso, aeropuertos, aerolineas, usuario, ct);
        if (salida is null || salida.Value.Oferta.Disponibles < cantidad ||
            (regreso is not null && (vuelta is null || vuelta.Value.Oferta.Disponibles < cantidad ||
                !compra.Compatibles(salida.Value.Oferta, vuelta.Value.Oferta))))
            return null;

        await using var tx = await motor.Base.Database.BeginTransactionAsync(ct);
        await motor.ConfigurarAuditoria(usuario, ct);
        await BloquearPublicacion(ct);
        var opcionIda = salida.Value.Solicitud is { } planIda ? await Materializar(planIda, cantidad, usuario, ct) : salida.Value.Oferta;
        var opcionVuelta = vuelta?.Solicitud is { } planVuelta
            ? await Materializar(planVuelta, cantidad, usuario, ct)
            : vuelta?.Oferta;
        if (opcionIda is null || (regreso is not null && (opcionVuelta is null || !compra.Compatibles(opcionIda, opcionVuelta))))
            return null;

        await tx.CommitAsync(ct);
        return (opcionIda.Opcion, opcionVuelta?.Opcion);
    }

    private Oferta Presentar(Plan plan, AeropuertoDeViaje origen, AeropuertoDeViaje destino,
        AerolineaDeViaje? aerolinea, int usuario, bool proteger) => new()
    {
        Origen = origen.Id, Destino = destino.Id, OrigenIata = origen.Codigo, DestinoIata = destino.Codigo,
        ZonaOrigen = origen.Zona, ZonaDestino = destino.Zona,
        Numero = plan.NumeroBase, IdAerolinea = aerolinea?.Id, Aerolinea = aerolinea?.Nombre ?? Operador, TarifaNombre = Tarifa,
        Moneda = Moneda, MonedaId = plan.Moneda, Precio = plan.Precio, Salida = plan.Salida, Llegada = plan.Llegada,
        Disponibles = 9,
        Escalas = plan.Escala is null ? [] : [new EscalaDelVuelo(0, plan.Escala.Lugar)],
        SeleccionBajoDemanda = proteger
            ? PrefijoOpcion + selecciones.Protect(JsonSerializer.Serialize(new Seleccion(motor.Actual, usuario, plan)), TimeSpan.FromMinutes(20))
            : null
    };

    private async Task<(Oferta Oferta, Plan? Solicitud)?> LeerOpcion(string opcion, AeropuertoDeViaje[] aeropuertos,
        AerolineaDeViaje[] aerolineas, int usuario, CancellationToken ct)
    {
        if (!EsSeleccion(opcion))
            return await compra.Resolver(opcion, ct) is { } oferta ? (oferta, null) : null;

        try
        {
            if (opcion.Length > 2200 || JsonSerializer.Deserialize<Seleccion>(selecciones.Unprotect(opcion[PrefijoOpcion.Length..])) is not { } valor ||
                valor.Motor != motor.Actual || valor.Usuario != usuario || valor.Plan.Salida <= MotorDeDatos.Ahora)
                return null;

            var plan = valor.Plan;
            var origen = aeropuertos.FirstOrDefault(a => a.Id == plan.Origen);
            var destino = aeropuertos.FirstOrDefault(a => a.Id == plan.Destino);
            var aerolinea = aerolineas.FirstOrDefault(a => a.Id == plan.IdAerolinea);
            if (plan.IdAerolinea.HasValue && aerolinea is null)
                return null;
            if (origen is null || destino is null || !CalendarioDeVuelos.Incluye(CompraDeVuelos.HoraLocal(plan.Salida, origen.Zona), CalendarioDeVuelos.Hoy))
                return null;
            return (Presentar(plan, origen, destino, aerolinea, usuario, proteger: false), plan);
        }
        catch (Exception ex) when (ex is CryptographicException or JsonException or ArgumentException)
        {
            return null;
        }
    }

    private static DateTime? SalidaUtc(DateOnly fecha, int hora, string identificador, DateTime ahora)
    {
        var zona = CompraDeVuelos.Zona(identificador);
        var local = fecha.ToDateTime(new TimeOnly(hora, 0));
        if (zona.IsInvalidTime(local))
            return null;

        var candidatos = zona.IsAmbiguousTime(local)
            ? zona.GetAmbiguousTimeOffsets(local).Select(offset => new DateTimeOffset(local, offset).UtcDateTime).Order().ToArray()
            : new[] { TimeZoneInfo.ConvertTimeToUtc(local, zona) };
        var salida = candidatos.Select(utc => DateTime.SpecifyKind(utc, DateTimeKind.Unspecified))
            .Where(utc => utc > ahora).Select(utc => (DateTime?)utc).FirstOrDefault();
        if (salida.HasValue)
            return salida;

        var cercana = ahora.AddMinutes(5);
        cercana = new DateTime(cercana.Year, cercana.Month, cercana.Day, cercana.Hour, cercana.Minute, 0);
        var horaCercana = CompraDeVuelos.HoraLocal(cercana, identificador);
        return DateOnly.FromDateTime(horaCercana) == fecha && horaCercana.Hour == hora ? cercana : null;
    }

    private static TimeSpan Duracion(double kilometros) => TimeSpan.FromMinutes(5 * Math.Ceiling((38 + kilometros * 60 / 790) / 5));

    private static (string Codigo, double Primero, double Segundo)? EncontrarEscala(AeropuertoDeViaje[] aeropuertos,
        AeropuertoDeViaje origen, AeropuertoDeViaje destino, double directo)
    {
        var opciones = new List<(string Codigo, double Primero, double Segundo)>();
        foreach (var otro in aeropuertos)
        {
            if (otro.Id == origen.Id || otro.Id == destino.Id ||
                !TryDistancia(origen, otro, out var primero) || !TryDistancia(otro, destino, out var segundo))
                continue;
            if (primero >= 300 && segundo >= 300 && primero + segundo <= directo * 1.30)
                opciones.Add((otro.Codigo.Trim(), primero, segundo));
        }
        return opciones.OrderBy(o => o.Primero + o.Segundo).ThenBy(o => o.Codigo, StringComparer.Ordinal)
            .Select(o => ((string Codigo, double Primero, double Segundo)?)o).FirstOrDefault();
    }

    internal static bool TryDistancia(AeropuertoDeViaje origen, AeropuertoDeViaje destino, out double kilometros)
    {
        kilometros = 0;
        if (!Coordenadas.TryGetValue(origen.Codigo.Trim(), out var o) || !Coordenadas.TryGetValue(destino.Codigo.Trim(), out var d))
            return false;
        const double radian = Math.PI / 180;
        var latitud = Math.Sin((d.Latitud - o.Latitud) * radian / 2);
        var longitud = Math.Sin((d.Longitud - o.Longitud) * radian / 2);
        var centro = latitud * latitud + Math.Cos(o.Latitud * radian) * Math.Cos(d.Latitud * radian) * longitud * longitud;
        kilometros = 2 * 6371 * Math.Asin(Math.Sqrt(Math.Clamp(centro, 0, 1)));
        return kilometros > 0;
    }

    // OurAirports (datos públicos), aeropuertos del catálogo inicial de AeroRuta.
    private static readonly Dictionary<string, (double Latitud, double Longitud)> Coordenadas = new(StringComparer.OrdinalIgnoreCase)
    {
        ["BCN"] = (41.297100, 2.078460),
        ["CUN"] = (21.040817, -86.873470),
        ["GDL"] = (20.523342, -103.310108),
        ["HND"] = (35.549678, 139.786958),
        ["JFK"] = (40.639447, -73.779317),
        ["LAX"] = (33.942501, -118.407997),
        ["LHR"] = (51.470748, -0.459909),
        ["MAD"] = (40.493407, -3.572249),
        ["MAN"] = (53.349375, -2.279521),
        ["MEX"] = (19.435822, -99.070330),
        ["MTY"] = (25.778521, -100.106989),
        ["NRT"] = (35.768580, 140.388714),
        ["YVR"] = (49.193901, -123.183998),
        ["YYZ"] = (43.675935, -79.629421)
    };
}
