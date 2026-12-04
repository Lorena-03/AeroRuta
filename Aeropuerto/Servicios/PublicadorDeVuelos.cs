using System.Data;
using System.Text.Json;
using Aeropuerto.Models;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Storage;

namespace Aeropuerto.Servicios;

public sealed partial class PublicadorDeVuelos(MotorDeDatos motor)
{
    private const string Prefijo = "ARV";
    private const bool Activo = MotorDeDatos.Activo;
    private static readonly TimeSpan Margen = TimeSpan.FromMinutes(45);

    public sealed record Resultado(int Vuelos, int Tarifas, int Escalas, int DiasCubiertos, int RutasDiarias);
    private sealed record AeropuertoBase(int Id, string Codigo);
    private sealed record TarifaDePlantilla(int Vuelo, string Nombre, decimal Precio, int Moneda, int Decimales, string? Condiciones);
    private sealed record TarifaBase(string Nombre, decimal Precio, int Moneda, int Decimales, string? Condiciones);
    private sealed record Plantilla(int Id, int Aerolinea, int Origen, int Destino, int Avion, string Zona,
        DateTime Salida, DateTime Llegada, TarifaBase[] Tarifas, bool Directo);
    private sealed record Horario(string Codigo, int Aerolinea, int Origen, int Destino, int Avion, string Zona,
        DateTime Salida, DateTime Llegada, bool OcupaAvion, bool Disponible);
    private sealed record TarifaPublicada(string Nombre, decimal Precio, int Moneda, string? Condiciones);
    private sealed record EscalaPublicada(string Lugar, DateTime Llegada, DateTime Salida);
    private sealed record VueloPublicado(string Codigo, int Aerolinea, int Origen, int Destino, int Avion,
        DateTime Salida, DateTime Llegada, TarifaPublicada[] Tarifas, EscalaPublicada? Escala = null);

    internal async Task<Resultado?> PublicarComoSistema(CancellationToken ct)
    {
        var operador = await LeerOperadorRealista(ct);
        var usuario = await UsuarioDelCalendario(ct, operador?.Autor, soloRaiz: operador is null);
        return usuario == 0 ? null : await Publicar(usuario, ct);
    }

    public async Task<Resultado> Publicar(int usuario, CancellationToken ct)
    {
        if (await LeerOperadorRealista(ct) is not null)
            return await PublicarRedRealista(usuario, preparar: false, ct);

        var db = motor.Base;
        var hoy = CalendarioDeVuelos.Hoy;
        var fin = CalendarioDeVuelos.UltimaFecha(hoy);
        var ahora = MotorDeDatos.Ahora;
        await using var tx = await db.Database.BeginTransactionAsync(IsolationLevel.Serializable, ct);
        await motor.ConfigurarAuditoria(usuario, ct);
        var plantillas = (await LeerPlantillas(ct))
            .Where(p => p.Tarifas.Length != 0 && p.Llegada > p.Salida && p.Llegada - p.Salida < TimeSpan.FromDays(1))
            .ToArray();
        if (plantillas.Length == 0)
            throw new InvalidOperationException("Carga vuelos base con un avión con asientos y al menos una tarifa activa.");

        var jornadas = plantillas.GroupBy(p => FechaLocal(p.Salida, p.Zona)).OrderBy(g => g.Key)
            .Select(g => g.OrderBy(p => p.Salida).ToArray()).ToArray();
        var inicioPatron = plantillas.Min(p => FechaLocal(p.Salida, p.Zona));
        var guardados = await LeerGuardados(hoy.AddDays(-2).ToDateTime(TimeOnly.MinValue),
            fin.AddDays(6).ToDateTime(TimeOnly.MinValue), ct);
        var fechasPublicadas = guardados.Where(v => v.Codigo.StartsWith(Prefijo, StringComparison.Ordinal))
            .Select(v => FechaLocal(v.Salida, v.Zona)).ToHashSet();
        var fechasConVuelo = guardados.Where(v => v.Disponible && v.Salida > ahora)
            .Select(v => FechaLocal(v.Salida, v.Zona)).ToHashSet();
        var agenda = guardados.Where(v => v.OcupaAvion).GroupBy(v => v.Avion)
            .ToDictionary(g => g.Key, g => g.Select(v => (v.Salida, v.Llegada)).ToList());
        var horarios = guardados.Where(v => v.OcupaAvion)
            .Select(v => (v.Aerolinea, v.Origen, v.Destino, v.Salida)).ToHashSet();
        var nuevos = new List<VueloPublicado>();
        var aeropuertos = await LeerAeropuertos(ct);
        var mxn = motor.UsaPostgreSql
            ? await motor.Postgres.Monedas.Where(m => m.Estatus == Activo && m.CodigoISO3 == "MXN").Select(m => m.IdMoneda).FirstOrDefaultAsync(ct)
            : await motor.Sql.Monedas.Where(m => m.Estatus == Activo && m.CodigoISO3 == "MXN").Select(m => m.IdMoneda).FirstOrDefaultAsync(ct);
        PublicarRed(plantillas, aeropuertos, guardados, hoy, fin, ahora, mxn, agenda, horarios, nuevos, fechasConVuelo);
        var rutasDiarias = PublicarFrecuencias(plantillas, aeropuertos, guardados, hoy, fin, agenda, horarios,
            nuevos, fechasConVuelo);

        for (var fecha = hoy; fecha <= fin; fecha = fecha.AddDays(1))
        {
            if (fechasPublicadas.Contains(fecha))
                continue;

            var indice = ((fecha.DayNumber - inicioPatron.DayNumber) % jornadas.Length + jornadas.Length) % jornadas.Length;
            foreach (var baseVuelo in jornadas[indice])
            {
                if (IntentarProgramar(baseVuelo, fecha, ahora, agenda, horarios) is { } vuelo)
                {
                    nuevos.Add(vuelo);
                    fechasConVuelo.Add(fecha);
                }
            }

            if (fechasConVuelo.Contains(fecha))
                continue;

            foreach (var baseVuelo in plantillas)
            {
                if (IntentarProgramar(baseVuelo, fecha, ahora, agenda, horarios, desdePrimeraHora: true) is not { } vuelo)
                    continue;
                nuevos.Add(vuelo);
                fechasConVuelo.Add(fecha);
                break;
            }
        }

        var totales = (Vuelos: 0, Tarifas: 0, Escalas: 0);
        foreach (var lote in nuevos.Chunk(768))
        {
            var (vuelos, tarifas, escalas) = await Insertar(lote, usuario, ct);
            totales = (totales.Vuelos + vuelos, totales.Tarifas + tarifas, totales.Escalas + escalas);
        }
        await tx.CommitAsync(ct);
        return new Resultado(totales.Vuelos, totales.Tarifas, totales.Escalas,
            fechasConVuelo.Count(f => f > hoy && f <= fin), rutasDiarias);
    }

    private static VueloPublicado? IntentarProgramar(Plantilla plantilla, DateOnly fecha, DateTime ahora,
        Dictionary<int, List<(DateTime Salida, DateTime Llegada)>> agenda,
        HashSet<(int Aerolinea, int Origen, int Destino, DateTime Salida)> horarios,
        bool desdePrimeraHora = false)
    {
        var zona = CompraDeVuelos.Zona(plantilla.Zona);
        var horaOriginal = TimeOnly.FromDateTime(CompraDeVuelos.HoraLocal(plantilla.Salida, plantilla.Zona));
        var horaInicio = desdePrimeraHora ? TimeOnly.MinValue : horaOriginal;
        var duracion = plantilla.Llegada - plantilla.Salida;
        if (!agenda.TryGetValue(plantilla.Avion, out var intervalos))
            agenda[plantilla.Avion] = intervalos = [];

        for (var local = fecha.ToDateTime(horaInicio); DateOnly.FromDateTime(local) == fecha; local = local.AddMinutes(30))
        {
            if (zona.IsInvalidTime(local))
                continue;

            var salida = DateTime.SpecifyKind(TimeZoneInfo.ConvertTimeToUtc(local, zona), DateTimeKind.Unspecified);
            if (salida <= ahora || horarios.Contains((plantilla.Aerolinea, plantilla.Origen, plantilla.Destino, salida)))
                continue;

            var llegada = salida + duracion;
            if (intervalos.Any(i => i.Salida < llegada + Margen && i.Llegada + Margen > salida))
                continue;

            intervalos.Add((salida, llegada));
            horarios.Add((plantilla.Aerolinea, plantilla.Origen, plantilla.Destino, salida));
            return new VueloPublicado(Prefijo + plantilla.Id.ToString("D10"), plantilla.Aerolinea, plantilla.Origen,
                plantilla.Destino, plantilla.Avion, salida, llegada, PrepararTarifas(plantilla.Tarifas, local));
        }
        return null;
    }

    private static DateOnly FechaLocal(DateTime fecha, string zona) => DateOnly.FromDateTime(CompraDeVuelos.HoraLocal(fecha, zona));

    private static TarifaPublicada[] PrepararTarifas(TarifaBase[] tarifas, DateTime local, decimal factorServicio = 1m)
    {
        var factorDia = local.DayOfWeek is DayOfWeek.Friday or DayOfWeek.Saturday or DayOfWeek.Sunday ? 1.08m : 1m;
        var factorHora = local.Hour is >= 6 and < 10 or >= 17 and < 21 ? 1.05m : 1m;
        return tarifas.Select(t => new TarifaPublicada(t.Nombre,
            Math.Max(0.01m, decimal.Round(t.Precio * factorDia * factorHora * factorServicio, Math.Clamp(t.Decimales, 0, 4),
                MidpointRounding.AwayFromZero)), t.Moneda, t.Condiciones)).ToArray();
    }

    private Task<AeropuertoBase[]> LeerAeropuertos(CancellationToken ct) => motor.UsaPostgreSql
        ? motor.Postgres.Aeropuertos.AsNoTracking().Where(a => a.Estatus == Activo)
            .Select(a => new AeropuertoBase(a.IdAeropuerto, a.CodigoIATA)).ToArrayAsync(ct)
        : motor.Sql.Aeropuertos.AsNoTracking().Where(a => a.Estatus == Activo)
            .Select(a => new AeropuertoBase(a.IdAeropuerto, a.CodigoIATA)).ToArrayAsync(ct);

    private async Task<Plantilla[]> LeerPlantillas(CancellationToken ct)
    {
        var vuelos = await LeerVuelosBase(ct);
        if (vuelos.Length == 0)
            return [];
        var ids = vuelos.Select(v => v.Id).ToArray();
        var tarifas = motor.UsaPostgreSql
            ? await motor.Postgres.TarifasDeVuelos.AsNoTracking().Where(t => ids.Contains(t.IdVuelo) &&
                    t.Estatus == Activo && t.PrecioReferencia > 0 && t.IdMonedaNavigation.Estatus == Activo)
                .Select(t => new TarifaDePlantilla(t.IdVuelo, t.Nombre, t.PrecioReferencia, t.IdMoneda, t.IdMonedaNavigation.Decimales, t.Condiciones)).ToArrayAsync(ct)
            : await motor.Sql.TarifasDeVuelos.AsNoTracking().Where(t => ids.Contains(t.IdVuelo) &&
                    t.Estatus == Activo && t.PrecioReferencia > 0 && t.IdMonedaNavigation.Estatus == Activo)
                .Select(t => new TarifaDePlantilla(t.IdVuelo, t.Nombre, t.PrecioReferencia, t.IdMoneda, t.IdMonedaNavigation.Decimales, t.Condiciones)).ToArrayAsync(ct);
        var porVuelo = tarifas.ToLookup(t => t.Vuelo);
        return vuelos.Select(v => v with
        {
            Tarifas = porVuelo[v.Id].Select(t => new TarifaBase(t.Nombre, t.Precio, t.Moneda, t.Decimales, t.Condiciones)).ToArray()
        }).ToArray();
    }

    private Task<Plantilla[]> LeerVuelosBase(CancellationToken ct) => motor.UsaPostgreSql
        ? motor.Postgres.Vuelos.AsNoTracking()
            .Where(v => v.Estatus == Activo && v.EstadoVuelo != "CANCELADO" &&
                !v.NumeroVuelo.StartsWith(Prefijo) && !v.NumeroVuelo.StartsWith("ZP0") &&
                !v.NumeroVuelo.StartsWith(Oferta.PrefijoBajoDemanda) &&
                !v.NumeroVuelo.StartsWith(PrefijoDirecto) && !v.NumeroVuelo.StartsWith(PrefijoEscala) && !v.NumeroVuelo.StartsWith(PrefijoRed) &&
                v.IdAerolineaNavigation.Estatus == Activo && v.IdAvionNavigation.Estatus == Activo &&
                v.IdAeropuertoOrigenNavigation.Estatus == Activo && v.IdAeropuertoDestinoNavigation.Estatus == Activo &&
                v.IdAvionNavigation.Asientos.Any(a => a.Estatus == Activo))
            .Select(v => new Plantilla(v.IdVuelo, v.IdAerolinea, v.IdAeropuertoOrigen, v.IdAeropuertoDestino,
                v.IdAvion, v.IdAeropuertoOrigenNavigation.ZonaHoraria, v.SalidaProgramada, v.LlegadaProgramada, Array.Empty<TarifaBase>(),
                !v.Escalas.Any(e => e.Estatus == Activo)))
            .ToArrayAsync(ct)
        : motor.Sql.Vuelos.AsNoTracking()
            .Where(v => v.Estatus == Activo && v.EstadoVuelo != "CANCELADO" &&
                !v.NumeroVuelo.StartsWith(Prefijo) && !v.NumeroVuelo.StartsWith("ZP0") &&
                !v.NumeroVuelo.StartsWith(Oferta.PrefijoBajoDemanda) &&
                !v.NumeroVuelo.StartsWith(PrefijoDirecto) && !v.NumeroVuelo.StartsWith(PrefijoEscala) && !v.NumeroVuelo.StartsWith(PrefijoRed) &&
                v.IdAerolineaNavigation.Estatus == Activo && v.IdAvionNavigation.Estatus == Activo &&
                v.IdAeropuertoOrigenNavigation.Estatus == Activo && v.IdAeropuertoDestinoNavigation.Estatus == Activo &&
                v.IdAvionNavigation.Asientos.Any(a => a.Estatus == Activo))
            .Select(v => new Plantilla(v.IdVuelo, v.IdAerolinea, v.IdAeropuertoOrigen, v.IdAeropuertoDestino,
                v.IdAvion, v.IdAeropuertoOrigenNavigation.ZonaHoraria, v.SalidaProgramada, v.LlegadaProgramada, Array.Empty<TarifaBase>(),
                !v.Escalas.Any(e => e.Estatus == Activo)))
            .ToArrayAsync(ct);

    private Task<Horario[]> LeerGuardados(DateTime desde, DateTime hasta, CancellationToken ct) => motor.UsaPostgreSql
        ? motor.Postgres.Vuelos.AsNoTracking()
            .Where(v => v.LlegadaProgramada >= desde && v.SalidaProgramada < hasta &&
                !v.NumeroVuelo.StartsWith(Oferta.PrefijoBajoDemanda))
            .Select(v => new Horario(v.NumeroVuelo, v.IdAerolinea, v.IdAeropuertoOrigen, v.IdAeropuertoDestino,
                v.IdAvion, v.IdAeropuertoOrigenNavigation.ZonaHoraria, v.SalidaProgramada, v.LlegadaProgramada,
                v.Estatus == Activo && v.EstadoVuelo != "CANCELADO",
                v.Estatus == Activo && v.EstadoVuelo == "PROGRAMADO" &&
                v.TarifasDeVuelos.Any(t => t.Estatus == Activo && t.PrecioReferencia > 0 && t.IdMonedaNavigation.Estatus == Activo)))
            .ToArrayAsync(ct)
        : motor.Sql.Vuelos.AsNoTracking()
            .Where(v => v.LlegadaProgramada >= desde && v.SalidaProgramada < hasta &&
                !v.NumeroVuelo.StartsWith(Oferta.PrefijoBajoDemanda))
            .Select(v => new Horario(v.NumeroVuelo, v.IdAerolinea, v.IdAeropuertoOrigen, v.IdAeropuertoDestino,
                v.IdAvion, v.IdAeropuertoOrigenNavigation.ZonaHoraria, v.SalidaProgramada, v.LlegadaProgramada,
                v.Estatus == Activo && v.EstadoVuelo != "CANCELADO",
                v.Estatus == Activo && v.EstadoVuelo == "PROGRAMADO" &&
                v.TarifasDeVuelos.Any(t => t.Estatus == Activo && t.PrecioReferencia > 0 && t.IdMonedaNavigation.Estatus == Activo)))
            .ToArrayAsync(ct);

    private async Task<(int, int, int)> Insertar(VueloPublicado[] nuevos, int usuario, CancellationToken ct)
    {

        var db = motor.Base;
        await using var comando = db.Database.GetDbConnection().CreateCommand();
        comando.Transaction = db.Database.CurrentTransaction!.GetDbTransaction();
        comando.CommandTimeout = 120;
        comando.CommandText = motor.UsaPostgreSql ? InsercionPostgres : InsercionSql;

        var agenda = comando.CreateParameter();
        agenda.ParameterName = "@plan";
        agenda.Value = JsonSerializer.Serialize(nuevos);
        agenda.DbType = DbType.String;
        comando.Parameters.Add(agenda);

        var actor = comando.CreateParameter();
        actor.ParameterName = "@usuario";
        actor.Value = usuario;
        actor.DbType = DbType.Int32;
        comando.Parameters.Add(actor);

        await using var filas = await comando.ExecuteReaderAsync(ct);
        if (!await filas.ReadAsync(ct))
            throw new InvalidOperationException("No se obtuvo el resultado de la publicación.");
        return (filas.GetInt32(0), filas.GetInt32(1), filas.GetInt32(2));
    }

    private const string InsercionSql = """
        SET NOCOUNT ON;
        DECLARE @vuelos table (IdVuelo int, Codigo varchar(15) NOT NULL, Salida datetime2 NOT NULL,
            PRIMARY KEY (Codigo, Salida));
        DECLARE @agenda table (Codigo varchar(15) NOT NULL, Aerolinea int, Origen int, Destino int, Avion int,
            Salida datetime2 NOT NULL, Llegada datetime2, Tarifas nvarchar(max), Escala nvarchar(max),
            PRIMARY KEY (Codigo, Salida));
        INSERT @agenda SELECT * FROM OPENJSON(@plan) WITH
            (Codigo varchar(15), Aerolinea int, Origen int, Destino int, Avion int,
             Salida datetime2, Llegada datetime2, Tarifas nvarchar(max) AS JSON, Escala nvarchar(max) AS JSON)
        OPTION (MAXDOP 1, MAX_GRANT_PERCENT = 0.1);

        INSERT dbo.Vuelos (NumeroVuelo, IdAerolinea, IdAeropuertoOrigen, IdAeropuertoDestino, IdAvion,
            SalidaProgramada, LlegadaProgramada, EstadoVuelo, Estatus, CreadoPor)
        OUTPUT inserted.IdVuelo, inserted.NumeroVuelo, inserted.SalidaProgramada INTO @vuelos
        SELECT a.Codigo, a.Aerolinea, a.Origen, a.Destino, a.Avion, a.Salida, a.Llegada, 'PROGRAMADO', 1, @usuario
        FROM @agenda a
        OPTION (MAXDOP 1, MAX_GRANT_PERCENT = 0.1);

        INSERT dbo.TarifasDeVuelos (IdVuelo, Nombre, PrecioReferencia, IdMoneda, Condiciones, CreadoPor, Estatus)
        SELECT v.IdVuelo, t.Nombre, t.Precio, t.Moneda, t.Condiciones, @usuario, 1
        FROM @vuelos v JOIN @agenda a ON a.Codigo = v.Codigo AND a.Salida = v.Salida
        CROSS APPLY OPENJSON(a.Tarifas) WITH (Nombre varchar(80), Precio decimal(19,4), Moneda int, Condiciones varchar(500)) t
        OPTION (LOOP JOIN, MAXDOP 1, MAX_GRANT_PERCENT = 0.1);
        DECLARE @totalTarifas int = @@ROWCOUNT;

        INSERT dbo.Escalas (IdVuelo, Orden, Lugar, LlegadaProgramada, SalidaProgramada, CreadoPor, Estatus)
        SELECT v.IdVuelo, 1, e.Lugar, e.Llegada, e.Salida, @usuario, 1
        FROM @vuelos v JOIN @agenda a ON a.Codigo = v.Codigo AND a.Salida = v.Salida
        CROSS APPLY OPENJSON(a.Escala) WITH (Lugar varchar(160), Llegada datetime2, Salida datetime2) e
        OPTION (LOOP JOIN, MAXDOP 1, MAX_GRANT_PERCENT = 0.1);
        DECLARE @totalEscalas int = @@ROWCOUNT;
        SELECT (SELECT COUNT(*) FROM @vuelos), @totalTarifas, @totalEscalas;
        """;

    private const string InsercionPostgres = """
        WITH agenda AS MATERIALIZED (
            SELECT * FROM jsonb_to_recordset(CAST(@plan AS jsonb)) AS a(
                "Codigo" text, "Aerolinea" integer, "Origen" integer, "Destino" integer, "Avion" integer,
                "Salida" timestamp, "Llegada" timestamp, "Tarifas" jsonb, "Escala" jsonb)
        ), vuelos AS (
            INSERT INTO dbo."Vuelos" ("NumeroVuelo", "IdAerolinea", "IdAeropuertoOrigen", "IdAeropuertoDestino", "IdAvion",
                "SalidaProgramada", "LlegadaProgramada", "EstadoVuelo", "Estatus", "CreadoPor")
            SELECT "Codigo", "Aerolinea", "Origen", "Destino", "Avion", "Salida", "Llegada", 'PROGRAMADO', TRUE, @usuario FROM agenda
            RETURNING "IdVuelo", "NumeroVuelo", "SalidaProgramada"
        ), tarifas AS (
            INSERT INTO dbo."TarifasDeVuelos" ("IdVuelo", "Nombre", "PrecioReferencia", "IdMoneda", "Condiciones", "CreadoPor", "Estatus")
            SELECT v."IdVuelo", t."Nombre", t."Precio", t."Moneda", t."Condiciones", @usuario, TRUE
            FROM vuelos v JOIN agenda a ON a."Codigo" = v."NumeroVuelo" AND a."Salida" = v."SalidaProgramada"
            CROSS JOIN LATERAL jsonb_to_recordset(a."Tarifas") AS t("Nombre" text, "Precio" numeric, "Moneda" integer, "Condiciones" text)
            RETURNING "IdTarifaVuelo"
        ), escalas AS (
            INSERT INTO dbo."Escalas" ("IdVuelo", "Orden", "Lugar", "LlegadaProgramada", "SalidaProgramada", "CreadoPor", "Estatus")
            SELECT v."IdVuelo", 1, e."Lugar", e."Llegada", e."Salida", @usuario, TRUE
            FROM vuelos v JOIN agenda a ON a."Codigo" = v."NumeroVuelo" AND a."Salida" = v."SalidaProgramada"
            CROSS JOIN LATERAL jsonb_to_record(a."Escala") AS e("Lugar" text, "Llegada" timestamp, "Salida" timestamp)
            WHERE a."Escala" IS NOT NULL
            RETURNING "IdEscala"
        )
        SELECT (SELECT count(*)::integer FROM vuelos), (SELECT count(*)::integer FROM tarifas),
            (SELECT count(*)::integer FROM escalas);
        """;
}
