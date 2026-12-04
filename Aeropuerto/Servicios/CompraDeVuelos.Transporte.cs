using Aeropuerto.Models;
using Microsoft.EntityFrameworkCore;

namespace Aeropuerto.Servicios;

public sealed partial class CompraDeVuelos
{
    private const string VehiculoRentado = "Vehículo rentado";

    internal decimal? TasaAMxn(string moneda)
    {
        var codigo = moneda.Trim().ToUpperInvariant();
        if (codigo == "MXN")
            return 1m;

        var tasa = config.GetValue<decimal?>($"Aeropuerto:TiposDeCambioSimuladosAMxn:{codigo}");
        return tasa is > 0 ? tasa : null;
    }

    internal async Task<TransporteDeCompra[]> TransporteLlegada(Oferta llegada, int viajeros, CancellationToken ct)
    {
        var hoy = CalendarioDeVuelos.Hoy;
        var aeropuerto = llegada.Destino;
        var fechaLlegada = DateOnly.FromDateTime(HoraLocal(llegada.Llegada, llegada.ZonaDestino));
        string[] nombres = ["Taxi", "Autobus", "Autobús", VehiculoRentado];
        var tipos = motor.UsaPostgreSql
            ? await motor.Postgres.TiposDeTransportes.AsNoTracking()
                .Where(t => t.Estatus == Activo && nombres.Contains(t.Nombre))
                .Select(t => new OpcionCatalogo(t.IdTipoTransporte, t.Nombre)).ToArrayAsync(ct)
            : await motor.Sql.TiposDeTransportes.AsNoTracking()
                .Where(t => t.Estatus == Activo && nombres.Contains(t.Nombre))
                .Select(t => new OpcionCatalogo(t.IdTipoTransporte, t.Nombre)).ToArrayAsync(ct);
        var ids = tipos.Where(t => t.Nombre != VehiculoRentado).Select(t => t.Id).ToArray();

        var conductores = motor.UsaPostgreSql
            ? await (from a in motor.Postgres.AutorizacionesDeTransportes.AsNoTracking()
                     join v in motor.Postgres.Transportes.AsNoTracking() on a.IdTransporte equals v.IdTransporte
                     join c in motor.Postgres.Conductores.AsNoTracking() on v.IdTransporte equals c.IdTransporte
                     where a.IdAeropuerto == aeropuerto && a.Estatus == Activo && a.FechaInicio <= hoy && a.FechaFin >= hoy
                         && v.Estatus == Activo && ids.Contains(v.IdTipoTransporte)
                         && c.Estatus == Activo && c.VencimientoLicencia >= hoy
                     select new { Tipo = v.IdTipoTransporte, v.CapacidadPasajeros, c.IdConductor, c.NombreCompleto }).ToArrayAsync(ct)
            : await (from a in motor.Sql.AutorizacionesDeTransportes.AsNoTracking()
                     join v in motor.Sql.Transportes.AsNoTracking() on a.IdTransporte equals v.IdTransporte
                     join c in motor.Sql.Conductores.AsNoTracking() on v.IdTransporte equals c.IdTransporte
                     where a.IdAeropuerto == aeropuerto && a.Estatus == Activo && a.FechaInicio <= hoy && a.FechaFin >= hoy
                         && v.Estatus == Activo && ids.Contains(v.IdTipoTransporte)
                         && c.Estatus == Activo && c.VencimientoLicencia >= hoy
                     select new { Tipo = v.IdTipoTransporte, v.CapacidadPasajeros, c.IdConductor, c.NombreCompleto }).ToArrayAsync(ct);

        var porTipo = conductores.OrderByDescending(c => c.CapacidadPasajeros >= viajeros)
            .ThenBy(c => c.IdConductor).ToLookup(c => c.Tipo);
        var tarifas = await TarifasDeLlegada(aeropuerto, fechaLlegada, nombres, ct);
        var precios = tarifas.OrderByDescending(t => t.Inicio).ThenBy(t => t.Id)
            .GroupBy(t => NombreDeTransporte(t.Nombre))
            .ToDictionary(g => g.Key, g => g.First().Tarifa);

        return tipos.Select(t =>
        {
            var nombre = NombreDeTransporte(t.Nombre);
            var conductor = porTipo[t.Id].FirstOrDefault();
            var tarifa = precios.GetValueOrDefault(nombre);
            return new TransporteDeCompra(t.Id, nombre, conductor?.NombreCompleto, t.Nombre == VehiculoRentado,
                tarifa, conductor?.CapacidadPasajeros, tarifa is null ? null : TasaAMxn(tarifa.Moneda));
        }).OrderBy(t => t.Nombre).ToArray();
    }

    private static string NombreDeTransporte(string nombre) => nombre == "Autobus" ? "Autobús" : nombre;

    private sealed record PrecioDeLlegada(int Id, string Nombre, DateOnly Inicio, TarifaDeTraslado Tarifa);

    private Task<PrecioDeLlegada[]> TarifasDeLlegada(int aeropuerto, DateOnly fecha, string[] tipos, CancellationToken ct) =>
        motor.UsaPostgreSql
            ? motor.Postgres.TarifasDeTransportes.AsNoTracking()
                .Where(t => t.Estatus == Activo && t.Precio > 0 && tipos.Contains(t.Nombre)
                    && t.VigenciaInicio <= fecha && (t.VigenciaFin == null || t.VigenciaFin >= fecha)
                    && t.IdMonedaNavigation.Estatus == Activo && t.IdRutaTransporteNavigation.Estatus == Activo
                    && t.IdRutaTransporteNavigation.IdAeropuerto == aeropuerto && t.IdRutaTransporteNavigation.Origen.StartsWith("Aeropuerto "))
                .Select(t => new PrecioDeLlegada(t.IdTarifaTransporte, t.Nombre, t.VigenciaInicio,
                    new TarifaDeTraslado(t.Precio, t.IdMonedaNavigation.CodigoISO3, t.IdMonedaNavigation.Decimales,
                        t.IdRutaTransporteNavigation.Destino))).ToArrayAsync(ct)
            : motor.Sql.TarifasDeTransportes.AsNoTracking()
                .Where(t => t.Estatus == Activo && t.Precio > 0 && tipos.Contains(t.Nombre)
                    && t.VigenciaInicio <= fecha && (t.VigenciaFin == null || t.VigenciaFin >= fecha)
                    && t.IdMonedaNavigation.Estatus == Activo && t.IdRutaTransporteNavigation.Estatus == Activo
                    && t.IdRutaTransporteNavigation.IdAeropuerto == aeropuerto && t.IdRutaTransporteNavigation.Origen.StartsWith("Aeropuerto "))
                .Select(t => new PrecioDeLlegada(t.IdTarifaTransporte, t.Nombre, t.VigenciaInicio,
                    new TarifaDeTraslado(t.Precio, t.IdMonedaNavigation.CodigoISO3, t.IdMonedaNavigation.Decimales,
                        t.IdRutaTransporteNavigation.Destino))).ToArrayAsync(ct);
}
