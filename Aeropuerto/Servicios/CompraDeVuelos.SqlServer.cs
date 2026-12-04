using Aeropuerto.Datos.SqlServer;
using Aeropuerto.Models;
using Microsoft.EntityFrameworkCore;

namespace Aeropuerto.Servicios;

public sealed partial class CompraDeVuelos
{
    private async Task<Oferta[]> LeerOfertasSql(int[] ids, bool porVuelo, CancellationToken ct)
    {
        var db = motor.Sql;
        var ahora = MotorDeDatos.Ahora;
        // SQL Express puede esperar memoria al combinar las tarifas y todos los catálogos en una sola consulta.
        var consulta = db.TarifasDeVuelos.AsNoTracking().TagWith(AeropuertoSqlServerContext.ConsultaDeVuelos)
            .Where(t => t.Estatus == Activo && t.PrecioReferencia > 0);
        var tarifas = await (porVuelo ? consulta.Where(t => ids.Contains(t.IdVuelo)) : consulta.Where(t => ids.Contains(t.IdTarifaVuelo)))
            .Select(t => new { t.IdTarifaVuelo, t.IdVuelo, t.IdMoneda, t.Nombre, t.Condiciones, t.PrecioReferencia }).ToArrayAsync(ct);
        if (tarifas.Length == 0)
            return [];

        var idsVuelos = tarifas.Select(t => t.IdVuelo).Distinct().ToArray();
        var vuelos = await db.Vuelos.AsNoTracking().TagWith(AeropuertoSqlServerContext.ConsultaDeVuelos)
            .Where(v => idsVuelos.Contains(v.IdVuelo) && v.Estatus == Activo && v.EstadoVuelo == "PROGRAMADO"
                && v.SalidaProgramada > ahora && (v.NumeroVuelo.Length != 15 || !v.NumeroVuelo.StartsWith("ZP0")))
            .Select(v => new
            {
                v.IdVuelo, v.IdAvion, v.IdAerolinea, v.IdAeropuertoOrigen, v.IdAeropuertoDestino,
                v.NumeroVuelo, v.SalidaProgramada, v.LlegadaProgramada, v.IdSala
            }).ToDictionaryAsync(v => v.IdVuelo, ct);
        if (vuelos.Count == 0)
            return [];

        var idsAeropuertos = vuelos.Values.SelectMany(v => new[] { v.IdAeropuertoOrigen, v.IdAeropuertoDestino }).Distinct().ToArray();
        var aeropuertos = await db.Aeropuertos.AsNoTracking().Where(a => idsAeropuertos.Contains(a.IdAeropuerto) && a.Estatus == Activo)
            .Select(a => new { a.IdAeropuerto, a.CodigoIATA, a.ZonaHoraria }).ToDictionaryAsync(a => a.IdAeropuerto, ct);
        var idsAerolineas = vuelos.Values.Select(v => v.IdAerolinea).Distinct().ToArray();
        var aerolineas = await db.Aerolineas.AsNoTracking().Where(a => idsAerolineas.Contains(a.IdAerolinea) && a.Estatus == Activo)
            .ToDictionaryAsync(a => a.IdAerolinea, a => a.Nombre, ct);
        var idsAviones = vuelos.Values.Select(v => v.IdAvion).Distinct().ToArray();
        var aviones = await db.Aviones.AsNoTracking().Where(a => idsAviones.Contains(a.IdAvion) && a.Estatus == Activo)
            .Select(a => a.IdAvion).ToArrayAsync(ct);
        var idsMonedas = tarifas.Select(t => t.IdMoneda).Distinct().ToArray();
        var monedas = await db.Monedas.AsNoTracking().Where(m => idsMonedas.Contains(m.IdMoneda) && m.Estatus == Activo)
            .ToDictionaryAsync(m => m.IdMoneda, m => m.CodigoISO3, ct);

        var ofertas = new List<Oferta>(tarifas.Length);
        foreach (var tarifa in tarifas)
        {
            if (!vuelos.TryGetValue(tarifa.IdVuelo, out var vuelo) || !aviones.Contains(vuelo.IdAvion) ||
                !aerolineas.TryGetValue(vuelo.IdAerolinea, out var aerolinea) ||
                !aeropuertos.TryGetValue(vuelo.IdAeropuertoOrigen, out var origen) ||
                !aeropuertos.TryGetValue(vuelo.IdAeropuertoDestino, out var destino) ||
                !monedas.TryGetValue(tarifa.IdMoneda, out var moneda))
                continue;
            ofertas.Add(new Oferta
            {
                Tarifa = tarifa.IdTarifaVuelo, Vuelo = vuelo.IdVuelo, Avion = vuelo.IdAvion, Numero = vuelo.NumeroVuelo,
                IdAerolinea = vuelo.IdAerolinea, Aerolinea = aerolinea,
                TarifaNombre = tarifa.Nombre, Condiciones = tarifa.Condiciones, IdSala = vuelo.IdSala,
                Origen = origen.IdAeropuerto, OrigenIata = origen.CodigoIATA, ZonaOrigen = origen.ZonaHoraria,
                Destino = destino.IdAeropuerto, DestinoIata = destino.CodigoIATA, ZonaDestino = destino.ZonaHoraria,
                Salida = vuelo.SalidaProgramada, Llegada = vuelo.LlegadaProgramada,
                Precio = tarifa.PrecioReferencia, MonedaId = tarifa.IdMoneda, Moneda = moneda
            });
        }
        return ofertas.ToArray();
    }
}
