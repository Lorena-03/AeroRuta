using Aeropuerto.Models;
using Microsoft.EntityFrameworkCore;
using Pg = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Servicios;

public sealed partial class VuelosBajoDemanda
{
    private const string CodigoIataOperador = "ZZ";
    private const string CodigoIcaoOperador = "ZZZ";
    private const string Programado = "PROGRAMADO";
    private const string ModeloCabina = "Cabina virtual AeroRuta";
    private sealed record AsientoBase(string Numero, int Tipo, int Clase);

    private Task BloquearPublicacion(CancellationToken ct) => motor.UsaPostgreSql
        ? motor.Base.Database.ExecuteSqlRawAsync("SELECT pg_advisory_xact_lock(814279, 991);", ct)
        : motor.Base.Database.ExecuteSqlRawAsync("""
            DECLARE @resultado int;
            EXEC @resultado = sys.sp_getapplock @Resource = 'AeroRuta.VuelosBajoDemanda',
                @LockMode = 'Exclusive', @LockOwner = 'Transaction', @LockTimeout = 10000;
            IF @resultado < 0 THROW 51001, 'No se pudo bloquear la creacion de la salida.', 1;
            """, ct);

    private async Task<Oferta?> Materializar(Plan plan, int cantidad, int usuario, CancellationToken ct)
    {
        if (plan.Salida <= MotorDeDatos.Ahora)
            return null;
        var existentes = motor.UsaPostgreSql
            ? await motor.Postgres.Vuelos.AsNoTracking().Where(v => v.SalidaProgramada == plan.Salida &&
                    v.IdAeropuertoOrigen == plan.Origen && v.IdAeropuertoDestino == plan.Destino && v.NumeroVuelo.StartsWith(plan.NumeroBase) &&
                    (plan.IdAerolinea.HasValue ? v.IdAerolinea == plan.IdAerolinea : v.IdAerolineaNavigation.CodigoIATA == CodigoIataOperador))
                .Select(v => new VueloExistente(v.IdVuelo, v.NumeroVuelo)).ToArrayAsync(ct)
            : await motor.Sql.Vuelos.AsNoTracking().Where(v => v.SalidaProgramada == plan.Salida &&
                    v.IdAeropuertoOrigen == plan.Origen && v.IdAeropuertoDestino == plan.Destino && v.NumeroVuelo.StartsWith(plan.NumeroBase) &&
                    (plan.IdAerolinea.HasValue ? v.IdAerolinea == plan.IdAerolinea : v.IdAerolineaNavigation.CodigoIATA == CodigoIataOperador))
                .Select(v => new VueloExistente(v.IdVuelo, v.NumeroVuelo)).ToArrayAsync(ct);

        var existeSalidaVendible = false;
        foreach (var vuelo in existentes.OrderBy(v => v.Codigo, StringComparer.Ordinal))
        {
            var oferta = await compra.ResolverPorVuelo(vuelo.Id, plan.Moneda, ct);
            if (oferta is null)
                continue;
            existeSalidaVendible = true;
            if (oferta.Disponibles >= cantidad)
                return oferta;
        }
        if (existentes.Length > 0 && !existeSalidaVendible)
            return null;

        var codigos = existentes.Select(v => v.Codigo).ToHashSet(StringComparer.Ordinal);
        var numero = Enumerable.Range(0, 1000).Select(i => FormattableString.Invariant($"{plan.NumeroBase}{i:000}"))
            .FirstOrDefault(codigo => !codigos.Contains(codigo));
        if (numero is null)
            return null;

        var id = motor.UsaPostgreSql ? await CrearEnPostgres(plan, numero, usuario, ct) : await CrearEnSql(plan, numero, usuario, ct);
        if (id == 0)
            return null;
        var nueva = await compra.ResolverPorVuelo(id, plan.Moneda, ct);
        return nueva?.Disponibles >= cantidad ? nueva : null;
    }

    private async Task<int> CrearEnSql(Plan plan, string numero, int usuario, CancellationToken ct)
    {
        var db = motor.Sql;
        var aerolinea = await db.Aerolineas.SingleOrDefaultAsync(a => plan.IdAerolinea.HasValue
            ? a.IdAerolinea == plan.IdAerolinea : a.CodigoIATA == CodigoIataOperador, ct);
        if (plan.IdAerolinea.HasValue ? aerolinea?.Estatus != Activo :
            aerolinea is not null && (aerolinea.Nombre != Operador || aerolinea.Estatus != Activo))
            return 0;
        if (aerolinea is null)
        {
            aerolinea = new Sql.Aerolineas
            {
                Nombre = Operador, CodigoIATA = CodigoIataOperador, CodigoICAO = CodigoIcaoOperador, CreadoPor = usuario, Estatus = Activo
            };
            db.Add(aerolinea);
        }

        var matricula = plan.IdAerolinea.HasValue ? Matricula + "-" + aerolinea.CodigoIATA.Trim() : Matricula;
        var avion = await db.Aviones.SingleOrDefaultAsync(a => a.Matricula == matricula, ct);
        if (avion is not null && (avion.Modelo != ModeloCabina || avion.Estatus != Activo))
            return 0;
        if (avion is null)
        {
            var modelo = await db.Aviones.Where(a => a.Estatus == Activo &&
                    a.Asientos.Count(s => s.Estatus == Activo && s.IdTipoAsientoNavigation.Estatus == Activo &&
                        s.IdClaseVueloNavigation.Estatus == Activo) >= 9)
                .OrderBy(a => a.IdAvion).Select(a => a.IdAvion).FirstOrDefaultAsync(ct);
            if (modelo == 0)
                return 0;
            var cabina = await db.Asientos.Where(s => s.IdAvion == modelo && s.Estatus == Activo &&
                    s.IdTipoAsientoNavigation.Estatus == Activo && s.IdClaseVueloNavigation.Estatus == Activo)
                .Select(s => new AsientoBase(s.Numero, s.IdTipoAsiento, s.IdClaseVuelo)).ToArrayAsync(ct);
            avion = new Sql.Aviones
            {
                Matricula = matricula, Modelo = ModeloCabina, CapacidadPasajeros = cabina.Length,
                Descripcion = "Inventario por salida generada. Cabina de uso virtual.", CreadoPor = usuario, Estatus = Activo
            };
            db.Add(avion);
            db.AddRange(cabina.Select(s => new Sql.Asientos
            {
                IdAvionNavigation = avion, Numero = s.Numero, IdTipoAsiento = s.Tipo, IdClaseVuelo = s.Clase, CreadoPor = usuario, Estatus = Activo
            }));
        }

        var vuelo = new Sql.Vuelos
        {
            IdAerolineaNavigation = aerolinea, IdAvionNavigation = avion, NumeroVuelo = numero,
            IdAeropuertoOrigen = plan.Origen, IdAeropuertoDestino = plan.Destino, SalidaProgramada = plan.Salida,
            LlegadaProgramada = plan.Llegada, EstadoVuelo = Programado, CreadoPor = usuario, Estatus = Activo
        };
        db.Add(vuelo);
        db.Add(new Sql.TarifasDeVuelos
        {
            IdVueloNavigation = vuelo, Nombre = Tarifa, PrecioReferencia = plan.Precio, IdMoneda = plan.Moneda,
            CreadoPor = usuario, Estatus = Activo
        });
        if (plan.Escala is { } escala)
            db.Add(new Sql.Escalas
            {
                IdVueloNavigation = vuelo, Orden = 1, Lugar = escala.Lugar, LlegadaProgramada = escala.Llegada,
                SalidaProgramada = escala.Salida, CreadoPor = usuario, Estatus = Activo
            });
        await db.SaveChangesAsync(ct);
        return vuelo.IdVuelo;
    }

    private async Task<int> CrearEnPostgres(Plan plan, string numero, int usuario, CancellationToken ct)
    {
        var db = motor.Postgres;
        var aerolinea = await db.Aerolineas.SingleOrDefaultAsync(a => plan.IdAerolinea.HasValue
            ? a.IdAerolinea == plan.IdAerolinea : a.CodigoIATA == CodigoIataOperador, ct);
        if (plan.IdAerolinea.HasValue ? aerolinea?.Estatus != Activo :
            aerolinea is not null && (aerolinea.Nombre != Operador || aerolinea.Estatus != Activo))
            return 0;
        if (aerolinea is null)
        {
            aerolinea = new Pg.Aerolineas
            {
                Nombre = Operador, CodigoIATA = CodigoIataOperador, CodigoICAO = CodigoIcaoOperador, CreadoPor = usuario, Estatus = Activo
            };
            db.Add(aerolinea);
        }

        var matricula = plan.IdAerolinea.HasValue ? Matricula + "-" + aerolinea.CodigoIATA.Trim() : Matricula;
        var avion = await db.Aviones.SingleOrDefaultAsync(a => a.Matricula == matricula, ct);
        if (avion is not null && (avion.Modelo != ModeloCabina || avion.Estatus != Activo))
            return 0;
        if (avion is null)
        {
            var modelo = await db.Aviones.Where(a => a.Estatus == Activo &&
                    a.Asientos.Count(s => s.Estatus == Activo && s.IdTipoAsientoNavigation.Estatus == Activo &&
                        s.IdClaseVueloNavigation.Estatus == Activo) >= 9)
                .OrderBy(a => a.IdAvion).Select(a => a.IdAvion).FirstOrDefaultAsync(ct);
            if (modelo == 0)
                return 0;
            var cabina = await db.Asientos.Where(s => s.IdAvion == modelo && s.Estatus == Activo &&
                    s.IdTipoAsientoNavigation.Estatus == Activo && s.IdClaseVueloNavigation.Estatus == Activo)
                .Select(s => new AsientoBase(s.Numero, s.IdTipoAsiento, s.IdClaseVuelo)).ToArrayAsync(ct);
            avion = new Pg.Aviones
            {
                Matricula = matricula, Modelo = ModeloCabina, CapacidadPasajeros = cabina.Length,
                Descripcion = "Inventario por salida generada. Cabina de uso virtual.", CreadoPor = usuario, Estatus = Activo
            };
            db.Add(avion);
            db.AddRange(cabina.Select(s => new Pg.Asientos
            {
                IdAvionNavigation = avion, Numero = s.Numero, IdTipoAsiento = s.Tipo, IdClaseVuelo = s.Clase, CreadoPor = usuario, Estatus = Activo
            }));
        }

        var vuelo = new Pg.Vuelos
        {
            IdAerolineaNavigation = aerolinea, IdAvionNavigation = avion, NumeroVuelo = numero,
            IdAeropuertoOrigen = plan.Origen, IdAeropuertoDestino = plan.Destino, SalidaProgramada = plan.Salida,
            LlegadaProgramada = plan.Llegada, EstadoVuelo = Programado, CreadoPor = usuario, Estatus = Activo
        };
        db.Add(vuelo);
        db.Add(new Pg.TarifasDeVuelos
        {
            IdVueloNavigation = vuelo, Nombre = Tarifa, PrecioReferencia = plan.Precio, IdMoneda = plan.Moneda,
            CreadoPor = usuario, Estatus = Activo
        });
        if (plan.Escala is { } escala)
            db.Add(new Pg.Escalas
            {
                IdVueloNavigation = vuelo, Orden = 1, Lugar = escala.Lugar, LlegadaProgramada = escala.Llegada,
                SalidaProgramada = escala.Salida, CreadoPor = usuario, Estatus = Activo
            });
        await db.SaveChangesAsync(ct);
        return vuelo.IdVuelo;
    }
}
