using Aeropuerto.Models;
using Aeropuerto.Datos.SqlServer;
using Microsoft.EntityFrameworkCore;

namespace Aeropuerto.Servicios;

public sealed class InventarioDeVuelos(MotorDeDatos motor, IConfiguration config)
{
    private const bool Activo = MotorDeDatos.Activo;
    public const int MinutosReserva = 30;
    internal static DateTime VencidasHasta => MotorDeDatos.Ahora.AddMinutes(-MinutosReserva);

    public async Task<int> Cupo(Oferta vuelo, CancellationToken ct) =>
        (await Cabina(vuelo, ct)).Count(a => !a.Ocupado);

    public Task<AsientoDeCabina[]> Cabina(Oferta vuelo, CancellationToken ct)
    {
        var limite = VencidasHasta;
        return motor.UsaPostgreSql
        ? motor.Postgres.Asientos.AsNoTracking()
            .Where(a => a.IdAvion == vuelo.Avion && a.Estatus == Activo &&
                a.IdClaseVueloNavigation.Estatus == Activo && a.IdTipoAsientoNavigation.Estatus == Activo)
            .Select(a => new AsientoDeCabina(a.IdAsiento, a.Numero, a.IdClaseVueloNavigation.Nombre, a.IdTipoAsientoNavigation.Nombre,
                a.Boletos.Any(b => !b.BajaLogica && b.IdVentaBoletoNavigation.IdVuelo == vuelo.Vuelo &&
                    (b.IdVentaBoletoNavigation.IdPagoNavigation.EstadoPago != "PENDIENTE" ||
                        b.IdVentaBoletoNavigation.IdPagoNavigation.FechaHoraPago > limite ||
                        !b.IdVentaBoletoNavigation.IdPagoNavigation.Referencia!.StartsWith(CompraDeVuelos.Prefijo) ||
                        b.IdVentaBoletoNavigation.IdPagoNavigation.VentasDeBoletos
                            .SelectMany(v => v.Boletos).Any(t => t.CheckIns != null)))))
            .ToArrayAsync(ct)
        : motor.Sql.Asientos.AsNoTracking().TagWith(AeropuertoSqlServerContext.ConsultaDeVuelos)
            .Where(a => a.IdAvion == vuelo.Avion && a.Estatus == Activo &&
                a.IdClaseVueloNavigation.Estatus == Activo && a.IdTipoAsientoNavigation.Estatus == Activo)
            .Select(a => new AsientoDeCabina(a.IdAsiento, a.Numero, a.IdClaseVueloNavigation.Nombre, a.IdTipoAsientoNavigation.Nombre,
                a.Boletos.Any(b => !b.BajaLogica && b.IdVentaBoletoNavigation.IdVuelo == vuelo.Vuelo &&
                    (b.IdVentaBoletoNavigation.IdPagoNavigation.EstadoPago != "PENDIENTE" ||
                        b.IdVentaBoletoNavigation.IdPagoNavigation.FechaHoraPago > limite ||
                        !b.IdVentaBoletoNavigation.IdPagoNavigation.Referencia!.StartsWith(CompraDeVuelos.Prefijo) ||
                        b.IdVentaBoletoNavigation.IdPagoNavigation.VentasDeBoletos
                            .SelectMany(v => v.Boletos).Any(t => t.CheckIns != null)))))
            .ToArrayAsync(ct);

    }

    internal Task LiberarVencidas(int[] vuelos, CancellationToken ct) =>
        motor.UsaPostgreSql ? LiberarPostgres(vuelos, ct) : LiberarSql(vuelos, ct);

    private async Task LiberarSql(int[] vuelos, CancellationToken ct)
    {
        var limite = VencidasHasta;
        var db = motor.Sql;
        var ids = await db.Pagos.Where(p => p.Estatus == Activo && p.EstadoPago == "PENDIENTE" &&
                p.Referencia!.StartsWith(CompraDeVuelos.Prefijo) && p.FechaHoraPago <= limite &&
                p.VentasDeBoletos.Any(v => vuelos.Contains(v.IdVuelo)) &&
                !p.VentasDeBoletos.SelectMany(v => v.Boletos).Any(b => b.CheckIns != null))
            .Select(p => p.IdPago).ToArrayAsync(ct);
        if (ids.Length == 0) return;

        await db.Boletos.Where(b => ids.Contains(b.IdVentaBoletoNavigation.IdPago) && b.IdAsiento != null)
            .ExecuteUpdateAsync(set => set.SetProperty(b => b.IdAsiento, (int?)null), ct);
        await db.Pagos.Where(p => ids.Contains(p.IdPago))
            .ExecuteUpdateAsync(set => set.SetProperty(p => p.EstadoPago, "VENCIDO"), ct);
    }

    private async Task LiberarPostgres(int[] vuelos, CancellationToken ct)
    {
        var limite = VencidasHasta;
        var db = motor.Postgres;
        var ids = await db.Pagos.Where(p => p.Estatus == Activo && p.EstadoPago == "PENDIENTE" &&
                p.Referencia!.StartsWith(CompraDeVuelos.Prefijo) && p.FechaHoraPago <= limite &&
                p.VentasDeBoletos.Any(v => vuelos.Contains(v.IdVuelo)) &&
                !p.VentasDeBoletos.SelectMany(v => v.Boletos).Any(b => b.CheckIns != null))
            .Select(p => p.IdPago).ToArrayAsync(ct);
        if (ids.Length == 0) return;

        await db.Boletos.Where(b => ids.Contains(b.IdVentaBoletoNavigation.IdPago) && b.IdAsiento != null)
            .ExecuteUpdateAsync(set => set.SetProperty(b => b.IdAsiento, (int?)null), ct);
        await db.Pagos.Where(p => ids.Contains(p.IdPago))
            .ExecuteUpdateAsync(set => set.SetProperty(p => p.EstadoPago, "VENCIDO"), ct);
    }

    public async Task<EquipajeContratable[]> Equipaje(string moneda, CancellationToken ct)
    {
        var seccion = config.GetSection("Aeropuerto:Equipaje");
        var tipos = motor.UsaPostgreSql
            ? await motor.Postgres.TiposDeEquipajes.AsNoTracking().Where(e => e.Estatus == Activo)
            .Select(e => new OpcionCatalogo(e.IdTipoEquipaje, e.Nombre)).ToArrayAsync(ct)
            : await motor.Sql.TiposDeEquipajes.AsNoTracking().Where(e => e.Estatus == Activo)
            .Select(e => new OpcionCatalogo(e.IdTipoEquipaje, e.Nombre)).ToArrayAsync(ct);
        var opciones = new List<EquipajeContratable>();
        foreach (var configurada in seccion.GetSection("Opciones").GetChildren())
        {
            var tipo = tipos.FirstOrDefault(t => string.Equals(t.Nombre, configurada["Tipo"], StringComparison.OrdinalIgnoreCase));
            var peso = configurada.GetValue<decimal>("Peso");
            var precio = configurada.GetSection("Precios").GetValue<decimal?>(moneda.Trim());
            if (tipo is not null && peso > 0 && precio is >= 0 && opciones.All(e => e.Id != tipo.Id))
                opciones.Add(new EquipajeContratable(tipo.Id, tipo.Nombre, peso, precio.Value));
        }
        return [.. opciones];
    }
}
