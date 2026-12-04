using System.Data;
using Aeropuerto.Models;
using Microsoft.EntityFrameworkCore;

namespace Aeropuerto.Servicios;

public sealed partial class PublicadorDeVuelos
{
    private sealed record RutaDeAerolinea(string Origen, string Destino, int Hora, int Minuto, int Duracion, decimal Precio);
    private sealed record ProgramacionDeAerolinea(string Iata, string Icao, string Nombre, RutaDeAerolinea[] Rutas);
    private sealed record AerolineaGuardada(int Id, string Iata, string Icao, string Nombre, bool Activa);

    private static readonly ProgramacionDeAerolinea[] AerolineasProgramadas =
    [
        new("X1", "XDA", "Air mexico",
        [
            new("MEX", "MTY", 8, 5, 105, 1640), new("MEX", "GDL", 7, 40, 95, 1490),
            new("MEX", "CUN", 10, 20, 145, 2190), new("MEX", "JFK", 15, 15, 315, 5890)
        ]),
        new("X2", "XDB", "Élite Airways",
        [
            new("GDL", "LAX", 11, 35, 205, 2960), new("GDL", "MEX", 8, 25, 95, 1280),
            new("GDL", "CUN", 7, 30, 175, 1830)
        ]),
        new("X3", "XDC", "Aerolux International",
        [
            new("MTY", "CUN", 8, 10, 145, 1590), new("MEX", "CUN", 13, 5, 145, 1780)
        ]),
        new("X4", "XDD", "AirVexa",
        [
            new("LAX", "JFK", 7, 25, 325, 5480), new("LAX", "LHR", 17, 40, 630, 11790)
        ]),
        new("X5", "XDE", "AeroExpress",
        [
            new("LAX", "HND", 11, 15, 700, 12890), new("LAX", "NRT", 12, 55, 690, 11590)
        ]),
        new("X6", "XDF", "Aero centro",
        [
            new("YYZ", "MEX", 9, 10, 315, 5790), new("YVR", "LAX", 8, 50, 180, 3490)
        ])
    ];

    internal static string[] CodigosAerolineasProgramadas { get; } = AerolineasProgramadas.Select(a => a.Icao).ToArray();

    internal async Task<Resultado?> PublicarAerolineas(bool preparar, CancellationToken ct)
    {
        var operador = await LeerOperadorRealista(ct);
        var usuario = await UsuarioDelCalendario(ct, operador?.Autor);
        if (usuario == 0)
            return null;

        var ahora = MotorDeDatos.Ahora;
        var hoy = CalendarioDeVuelos.Hoy;
        var fin = CalendarioDeVuelos.UltimaFecha(hoy);
        var db = motor.Base;
        await using var transaccion = await db.Database.BeginTransactionAsync(IsolationLevel.Serializable, ct);
        await motor.ConfigurarAuditoria(usuario, ct);

        var aeropuertos = await CatalogoDeAeropuertos(preparar: false, usuario, ahora, ct);
        var moneda = motor.UsaPostgreSql
            ? await motor.Postgres.Monedas.Where(m => m.Estatus == Activo && m.CodigoISO3 == "MXN")
                .Select(m => m.IdMoneda).SingleOrDefaultAsync(ct)
            : await motor.Sql.Monedas.Where(m => m.Estatus == Activo && m.CodigoISO3 == "MXN")
                .Select(m => m.IdMoneda).SingleOrDefaultAsync(ct);
        if (moneda == 0)
            throw new InvalidOperationException("Se necesita una moneda MXN activa para programar las aerolíneas.");

        var dias = new HashSet<DateOnly>();
        var nuevos = new List<VueloPublicado>();
        var rutas = 0;
        foreach (var linea in AerolineasProgramadas)
        {
            var aerolinea = await ResolverAerolinea(linea, preparar, usuario, ahora, ct);
            if (aerolinea is not int id)
                continue;

            var prefijo = "AR" + linea.Iata;
            var desde = hoy.AddDays(-3).ToDateTime(TimeOnly.MinValue);
            var guardados = motor.UsaPostgreSql
                ? await motor.Postgres.Vuelos.AsNoTracking()
                    .Where(v => v.IdAerolinea == id && v.NumeroVuelo.StartsWith(prefijo) && v.SalidaProgramada >= desde)
                    .Select(v => new { v.NumeroVuelo, v.SalidaProgramada, v.Estatus }).ToArrayAsync(ct)
                : await motor.Sql.Vuelos.AsNoTracking()
                    .Where(v => v.IdAerolinea == id && v.NumeroVuelo.StartsWith(prefijo) && v.SalidaProgramada >= desde)
                    .Select(v => new { v.NumeroVuelo, v.SalidaProgramada, v.Estatus }).ToArrayAsync(ct);
            var existentes = guardados.ToDictionary(v => (v.NumeroVuelo, v.SalidaProgramada), v => v.Estatus);

            foreach (var ruta in linea.Rutas)
            {
                if (!aeropuertos.TryGetValue(ruta.Origen, out var origen) || !aeropuertos.TryGetValue(ruta.Destino, out var destino))
                    continue;

                rutas++;
                var bloque = TimeSpan.FromMinutes(ruta.Duracion);
                var largo = ruta.Duracion > 500;
                var giro = TimeSpan.FromMinutes(largo ? 120 : 70);
                var prefijoFlota = $"ARX{linea.Iata}{ruta.Origen}{ruta.Destino}";
                var primero = await AvionProgramado(prefijoFlota + "1", largo, preparar, usuario, ct);
                var segundo = bloque + giro >= TimeSpan.FromHours(11)
                    ? await AvionProgramado(prefijoFlota + "2", largo, preparar, usuario, ct) : primero;
                TarifaBase[] tarifas =
                [
                    new("Básica", ruta.Precio, moneda, 2, "Artículo personal de hasta 10 kg."),
                    new("Clásica", ruta.Precio * 1.24m, moneda, 2, "Artículo personal y una maleta documentada de hasta 23 kg."),
                    new("Flexible", ruta.Precio * 1.47m, moneda, 2, "Incluye maleta documentada y cambios sujetos a diferencia tarifaria.")
                ];

                for (var fecha = hoy.AddDays(-2); fecha <= fin.AddDays(2); fecha = fecha.AddDays(1))
                {
                    var local = fecha.ToDateTime(new TimeOnly(ruta.Hora, ruta.Minuto));
                    var salida = DateTime.SpecifyKind(TimeZoneInfo.ConvertTimeToUtc(local, CompraDeVuelos.Zona(origen.Zona)),
                        DateTimeKind.Unspecified);
                    var avion = fecha.DayNumber % 2 == 0 ? primero : segundo;
                    Agendar(origen, destino, salida, avion);
                    Agendar(destino, origen, salida + bloque + giro, avion);
                }

                void Agendar(AeropuertoDeViaje salidaDe, AeropuertoDeViaje llegaA, DateTime salida, int avion)
                {
                    if (salida <= ahora)
                        return;
                    var numero = prefijo + salidaDe.Codigo + llegaA.Codigo;
                    var local = CompraDeVuelos.HoraLocal(salida, salidaDe.Zona);
                    if (!existentes.TryGetValue((numero, salida), out var activo))
                    {
                        nuevos.Add(new VueloPublicado(numero, id, salidaDe.Id, llegaA.Id, avion, salida, salida + bloque,
                            PrepararTarifas(tarifas, local)));
                        activo = Activo;
                    }
                    if (activo)
                        dias.Add(DateOnly.FromDateTime(local));
                }
            }
        }

        var vuelos = 0;
        var tarifasNuevas = 0;
        foreach (var lote in nuevos.Chunk(256))
        {
            var (insertados, tarifas, _) = await Insertar(lote, usuario, ct);
            vuelos += insertados;
            tarifasNuevas += tarifas;
        }

        await transaccion.CommitAsync(ct);
        return new Resultado(vuelos, tarifasNuevas, 0, dias.Count(d => d > hoy && d <= fin), rutas);
    }

    private async Task<int?> ResolverAerolinea(ProgramacionDeAerolinea linea, bool preparar, int usuario, DateTime ahora,
        CancellationToken ct)
    {
        var guardada = motor.UsaPostgreSql
            ? await motor.Postgres.Aerolineas.AsNoTracking().Where(a => a.CodigoIATA == linea.Iata || a.CodigoICAO == linea.Icao)
                .Select(a => new AerolineaGuardada(a.IdAerolinea, a.CodigoIATA, a.CodigoICAO, a.Nombre, a.Estatus)).SingleOrDefaultAsync(ct)
            : await motor.Sql.Aerolineas.AsNoTracking().Where(a => a.CodigoIATA == linea.Iata || a.CodigoICAO == linea.Icao)
                .Select(a => new AerolineaGuardada(a.IdAerolinea, a.CodigoIATA, a.CodigoICAO, a.Nombre, a.Estatus)).SingleOrDefaultAsync(ct);
        if (guardada is null)
        {
            if (preparar)
                throw new InvalidOperationException($"Falta el registro existente con código {linea.Icao}.");
            return null;
        }
        if (guardada.Iata.Trim() != linea.Iata || guardada.Icao.Trim() != linea.Icao)
            throw new InvalidOperationException($"Los códigos de {linea.Nombre} se cruzan con otra aerolínea del catálogo.");
        if (preparar && guardada.Nombre != linea.Nombre)
        {
            if (motor.UsaPostgreSql)
                await motor.Postgres.Aerolineas.Where(a => a.IdAerolinea == guardada.Id)
                    .ExecuteUpdateAsync(s => s.SetProperty(a => a.Nombre, linea.Nombre)
                        .SetProperty(a => a.ModificadoPor, usuario).SetProperty(a => a.FechaModificacion, ahora), ct);
            else
                await motor.Sql.Aerolineas.Where(a => a.IdAerolinea == guardada.Id)
                    .ExecuteUpdateAsync(s => s.SetProperty(a => a.Nombre, linea.Nombre)
                        .SetProperty(a => a.ModificadoPor, usuario).SetProperty(a => a.FechaModificacion, ahora), ct);
        }
        return guardada.Activa ? guardada.Id : null;
    }
}
