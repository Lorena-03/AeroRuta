using System.Data;
using Aeropuerto.Models;
using Microsoft.EntityFrameworkCore;
using Pg = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Servicios;

public sealed partial class CompraDeVuelos(MotorDeDatos motor, InventarioDeVuelos inventario, IConfiguration config)
{
    private const bool Activo = MotorDeDatos.Activo;
    public const string Prefijo = "WEB-";

    public Task<AeropuertoDeViaje[]> Aeropuertos(CancellationToken ct) => motor.UsaPostgreSql
        ? motor.Postgres.Aeropuertos.Where(a => a.Estatus == Activo).OrderBy(a => a.Nombre)
            .Select(a => new AeropuertoDeViaje(a.IdAeropuerto, a.Nombre, a.CodigoIATA, a.ZonaHoraria)).ToArrayAsync(ct)
        : motor.Sql.Aeropuertos.Where(a => a.Estatus == Activo).OrderBy(a => a.Nombre)
            .Select(a => new AeropuertoDeViaje(a.IdAeropuerto, a.Nombre, a.CodigoIATA, a.ZonaHoraria)).ToArrayAsync(ct);

    public Task<AerolineaDeViaje[]> Aerolineas(CancellationToken ct)
    {
        var codigos = PublicadorDeVuelos.CodigosAerolineasProgramadas;
        return motor.UsaPostgreSql
            ? motor.Postgres.Aerolineas.AsNoTracking().Where(a => a.Estatus == Activo && codigos.Contains(a.CodigoICAO))
                .OrderBy(a => a.Nombre).Select(a => new AerolineaDeViaje(a.IdAerolinea, a.Nombre, a.CodigoIATA)).ToArrayAsync(ct)
            : motor.Sql.Aerolineas.AsNoTracking().Where(a => a.Estatus == Activo && codigos.Contains(a.CodigoICAO))
                .OrderBy(a => a.Nombre).Select(a => new AerolineaDeViaje(a.IdAerolinea, a.Nombre, a.CodigoIATA)).ToArrayAsync(ct);
    }

    public static TimeZoneInfo Zona(string id) =>
        TimeZoneInfo.TryFindSystemTimeZoneById(id, out var zona) ? zona : TimeZoneInfo.Utc;

    public static DateTime HoraLocal(DateTime utc, string id) =>
        TimeZoneInfo.ConvertTimeFromUtc(DateTime.SpecifyKind(utc, DateTimeKind.Utc), Zona(id));

    public Task<Oferta[]> Buscar(AeropuertoDeViaje origen, AeropuertoDeViaje destino,
        DateOnly fecha, int cantidad, CancellationToken ct) => Buscar(origen, destino, fecha, null, cantidad, ct);

    public async Task<Oferta[]> Buscar(AeropuertoDeViaje origen, AeropuertoDeViaje destino,
        DateOnly fecha, int? hora, int cantidad, CancellationToken ct, int? aerolinea = null)
    {
        var desde = CalendarioDeVuelos.InicioUtc(fecha, origen.Zona);
        var hasta = CalendarioDeVuelos.InicioUtc(fecha.AddDays(1), origen.Zona);
        var programados = await LeerSalidas(desde, hasta, origen.Id, destino.Id, paraConexion: false, aerolinea, ct);
        var ids = programados.Where(v => hora is null || HoraLocal(v.Salida, origen.Zona).Hour == hora)
            .Select(v => v.Vuelo).ToArray();
        var ofertas = await LeerOfertas(ids, ct);

        foreach (var vuelo in ofertas.GroupBy(o => o.Vuelo))
        {
            var disponibles = await inventario.Cupo(vuelo.First(), ct);
            foreach (var oferta in vuelo)
                oferta.Disponibles = disponibles;
        }
        var disponiblesPorVuelo = ofertas.Where(o => o.Disponibles >= cantidad).ToArray();
        await AnexarEscalas(disponiblesPorVuelo, ct);
        var conexiones = await BuscarConexiones(origen, destino.Id, desde, hasta, hora, cantidad, aerolinea, ct);
        return disponiblesPorVuelo.Concat(conexiones).OrderBy(o => o.EsBajoDemanda)
            .ThenBy(o => o.Salida).ThenBy(o => o.Llegada).ThenBy(o => o.Precio).ToArray();
    }

    private Task<Oferta[]> LeerOfertas(int[] vuelos, CancellationToken ct)
    {
        if (vuelos.Length == 0)
            return Task.FromResult(Array.Empty<Oferta>());
        return motor.UsaPostgreSql
            ? OfertasPostgres().Where(o => vuelos.Contains(o.Vuelo)).ToArrayAsync(ct)
            : LeerOfertasSql(vuelos, porVuelo: true, ct);
    }

    internal async Task<Oferta?> ResolverPorVuelo(int vuelo, int moneda, CancellationToken ct)
    {
        Oferta? tarifa;
        if (motor.UsaPostgreSql)
        {
            var id = await motor.Postgres.TarifasDeVuelos.AsNoTracking()
                .Where(t => t.IdVuelo == vuelo && t.IdMoneda == moneda && t.Estatus == Activo && t.PrecioReferencia > 0)
                .OrderBy(t => t.PrecioReferencia).ThenBy(t => t.IdTarifaVuelo).Select(t => t.IdTarifaVuelo).FirstOrDefaultAsync(ct);
            tarifa = id == 0 ? null : await OfertasPostgres().SingleOrDefaultAsync(o => o.Tarifa == id, ct);
        }
        else
        {
            var ofertas = await LeerOfertasSql([vuelo], porVuelo: true, ct);
            tarifa = ofertas.Where(o => o.MonedaId == moneda).OrderBy(o => o.Precio).ThenBy(o => o.Tarifa).FirstOrDefault();
        }
        if (tarifa is not null)
            tarifa.Disponibles = await inventario.Cupo(tarifa, ct);
        return tarifa;
    }

    private Task<Oferta[]> LeerSalidas(DateTime desde, DateTime hasta, int? origen, int? destino, bool paraConexion, int? aerolinea,
        CancellationToken ct) => motor.UsaPostgreSql
        ? motor.Postgres.Vuelos.AsNoTracking().Where(v => v.Estatus == Activo && v.EstadoVuelo == "PROGRAMADO" &&
                v.SalidaProgramada >= desde && v.SalidaProgramada < hasta &&
                (aerolinea == null || v.IdAerolinea == aerolinea) &&
                (origen == null || v.IdAeropuertoOrigen == origen) && (destino == null || v.IdAeropuertoDestino == destino) &&
                (!paraConexion || (!v.NumeroVuelo.StartsWith(Oferta.PrefijoBajoDemanda) && !v.NumeroVuelo.StartsWith("ZP0"))))
            .Select(v => new Oferta { Vuelo = v.IdVuelo, Origen = v.IdAeropuertoOrigen, Destino = v.IdAeropuertoDestino,
                Salida = v.SalidaProgramada, Llegada = v.LlegadaProgramada }).ToArrayAsync(ct)
        : motor.Sql.Vuelos.AsNoTracking().TagWith(Sql.AeropuertoSqlServerContext.ConsultaDeVuelos)
            .Where(v => v.Estatus == Activo && v.EstadoVuelo == "PROGRAMADO" &&
                v.SalidaProgramada >= desde && v.SalidaProgramada < hasta &&
                (aerolinea == null || v.IdAerolinea == aerolinea) &&
                (origen == null || v.IdAeropuertoOrigen == origen) && (destino == null || v.IdAeropuertoDestino == destino) &&
                (!paraConexion || (!v.NumeroVuelo.StartsWith(Oferta.PrefijoBajoDemanda) && !v.NumeroVuelo.StartsWith("ZP0"))))
            .Select(v => new Oferta { Vuelo = v.IdVuelo, Origen = v.IdAeropuertoOrigen, Destino = v.IdAeropuertoDestino,
                Salida = v.SalidaProgramada, Llegada = v.LlegadaProgramada }).ToArrayAsync(ct);

    public async Task<Oferta?> Resolver(string? opcion, CancellationToken ct)
    {
        if (opcion is null || opcion.Length > MaxTramos * 11 - 1)
            return null;

        var claves = opcion.Split('-');
        if (claves.Length > MaxTramos)
            return null;
        var ids = new int[claves.Length];
        for (var i = 0; i < claves.Length; i++)
        {
            if (!int.TryParse(claves[i], out ids[i]) || ids[i] <= 0)
                return null;
        }
        var ofertas = motor.UsaPostgreSql
            ? await OfertasPostgres().Where(o => ids.Contains(o.Tarifa)).ToArrayAsync(ct)
            : await LeerOfertasSql(ids, porVuelo: false, ct);
        var tarifas = ofertas.ToDictionary(o => o.Tarifa);
        if (tarifas.Count != ids.Length)
            return null;

        var tramos = ids.Select(id => tarifas[id]).ToArray();
        if (!CalendarioDeVuelos.Incluye(HoraLocal(tramos[0].Salida, tramos[0].ZonaOrigen), CalendarioDeVuelos.Hoy) ||
            tramos.Zip(tramos.Skip(1)).Any(t => !EsConexion(t.First, t.Second)) ||
            tramos.Select(t => t.Origen).Append(tramos[^1].Destino).Distinct().Count() != tramos.Length + 1)
            return null;

        foreach (var tramo in tramos)
            tramo.Disponibles = await inventario.Cupo(tramo, ct);
        await AnexarEscalas(tramos, ct);
        return tramos.Length == 1 ? tramos[0] : Combinar(tramos);
    }

    private async Task AnexarEscalas(Oferta[] ofertas, CancellationToken ct)
    {
        if (ofertas.Length == 0)
            return;

        var ids = ofertas.Select(o => o.Vuelo).Distinct().ToArray();
        var escalas = motor.UsaPostgreSql
            ? await motor.Postgres.Escalas.AsNoTracking().Where(e => e.Estatus == Activo && ids.Contains(e.IdVuelo))
                .OrderBy(e => e.Orden).Select(e => new EscalaDelVuelo(e.IdVuelo, e.Lugar)).ToArrayAsync(ct)
            : await motor.Sql.Escalas.AsNoTracking().TagWith(Sql.AeropuertoSqlServerContext.ConsultaDeVuelos)
                .Where(e => e.Estatus == Activo && ids.Contains(e.IdVuelo))
                .OrderBy(e => e.Orden).Select(e => new EscalaDelVuelo(e.IdVuelo, e.Lugar)).ToArrayAsync(ct);
        var porVuelo = escalas.GroupBy(e => e.Vuelo).ToDictionary(g => g.Key, g => g.ToArray());
        foreach (var oferta in ofertas)
            oferta.Escalas = porVuelo.GetValueOrDefault(oferta.Vuelo) ?? [];
    }

    internal async Task AnexarAbordaje(IEnumerable<Oferta> itinerarios, CancellationToken ct)
    {
        var tramos = itinerarios.SelectMany(o => o.Tramos).Distinct().ToArray();
        var salas = await AbordajeDeVuelos.Consultar(motor, tramos.Select(t => t.Origen), ct);
        foreach (var tramo in tramos)
            tramo.Abordaje = AbordajeDeVuelos.Resolver(salas[tramo.Origen], tramo.IdSala, tramo.Destino, tramo.Salida);
    }

    public bool Compatibles(Oferta ida, Oferta regreso) => ida.Origen == regreso.Destino &&
        ida.Destino == regreso.Origen && regreso.Salida >= ida.Llegada && ida.MonedaId == regreso.MonedaId;

    private IQueryable<Oferta> OfertasPostgres()
    {
        var ahora = MotorDeDatos.Ahora;
        return motor.Postgres.TarifasDeVuelos.AsNoTracking()
            .Where(t => t.Estatus == Activo && t.PrecioReferencia > 0 && t.IdMonedaNavigation.Estatus == Activo)
            .Where(t => t.IdVueloNavigation.Estatus == Activo && t.IdVueloNavigation.EstadoVuelo == "PROGRAMADO" &&
                t.IdVueloNavigation.SalidaProgramada > ahora && t.IdVueloNavigation.IdAvionNavigation.Estatus == Activo &&
                (t.IdVueloNavigation.NumeroVuelo.Length != 15 || !t.IdVueloNavigation.NumeroVuelo.StartsWith("ZP0")) &&
                t.IdVueloNavigation.IdAerolineaNavigation.Estatus == Activo &&
                t.IdVueloNavigation.IdAeropuertoOrigenNavigation.Estatus == Activo &&
                t.IdVueloNavigation.IdAeropuertoDestinoNavigation.Estatus == Activo)
            .Select(t => new Oferta
            {
                Tarifa = t.IdTarifaVuelo, Vuelo = t.IdVuelo, Avion = t.IdVueloNavigation.IdAvion, IdSala = t.IdVueloNavigation.IdSala,
                Numero = t.IdVueloNavigation.NumeroVuelo, IdAerolinea = t.IdVueloNavigation.IdAerolinea,
                Aerolinea = t.IdVueloNavigation.IdAerolineaNavigation.Nombre,
                TarifaNombre = t.Nombre, Condiciones = t.Condiciones,
                Origen = t.IdVueloNavigation.IdAeropuertoOrigen, Destino = t.IdVueloNavigation.IdAeropuertoDestino,
                OrigenIata = t.IdVueloNavigation.IdAeropuertoOrigenNavigation.CodigoIATA,
                DestinoIata = t.IdVueloNavigation.IdAeropuertoDestinoNavigation.CodigoIATA,
                ZonaOrigen = t.IdVueloNavigation.IdAeropuertoOrigenNavigation.ZonaHoraria,
                ZonaDestino = t.IdVueloNavigation.IdAeropuertoDestinoNavigation.ZonaHoraria,
                Salida = t.IdVueloNavigation.SalidaProgramada, Llegada = t.IdVueloNavigation.LlegadaProgramada,
                Precio = t.PrecioReferencia, MonedaId = t.IdMoneda, Moneda = t.IdMonedaNavigation.CodigoISO3
            });
    }

    public record Cotizacion(string Motor, int Usuario, string Ida, string? Regreso, int Cantidad,
        decimal PrecioIda, decimal? PrecioRegreso, int Moneda, EquipajeContratable[] Equipajes, Guid Operacion)
    {
        public string Referencia => Prefijo + Operacion.ToString("N").ToUpperInvariant();
        public int?[][]? EquipajeElegido { get; init; }
        public bool EquipajePorTrayecto { get; init; }

        internal bool CobraEquipaje(int tramo, int tramosIda) => !EquipajePorTrayecto || tramo == 0 || tramo == tramosIda;
    }

    public async Task<string?> Registrar(Cotizacion cotizacion, Acceso.Cuenta cuenta,
        FormularioDeCompra datos, string metodoDePago, CancellationToken ct)
    {
        var pasajeros = datos.Pasajeros;
        if (!datos.AceptaTerminos)
            return "Acepta los términos y condiciones para registrar la compra.";
        if (cotizacion.Usuario != cuenta.Id || cotizacion.Motor != motor.Actual ||
            cotizacion.Cantidad != pasajeros.Count || pasajeros.Count is < 1 or > 9)
            return "La cotización ya no es válida.";

        if (pasajeros.Any(p => !System.ComponentModel.DataAnnotations.Validator.TryValidateObject(p,
            new System.ComponentModel.DataAnnotations.ValidationContext(p), null, validateAllProperties: true) ||
            p.FechaNacimiento > CalendarioDeVuelos.Hoy))
            return "Completa los datos de cada pasajero con una fecha de nacimiento válida.";

        var db = motor.Base;
        await using var transaccion = await db.Database.BeginTransactionAsync(IsolationLevel.Serializable, ct);
        await motor.ConfigurarAuditoria(cuenta.Id, ct);
        var repetida = motor.UsaPostgreSql
            ? await motor.Postgres.Pagos.AnyAsync(p => p.CreadoPor == cuenta.Id && p.Referencia == cotizacion.Referencia, ct)
            : await motor.Sql.Pagos.AnyAsync(p => p.CreadoPor == cuenta.Id && p.Referencia == cotizacion.Referencia, ct);
        if (repetida)
            return null;

        var ida = await Resolver(cotizacion.Ida, ct);
        var regreso = cotizacion.Regreso is { } opcion ? await Resolver(opcion, ct) : null;
        if (ida is null || ida.Disponibles < pasajeros.Count ||
            (cotizacion.Regreso is not null && (regreso is null || regreso.Disponibles < pasajeros.Count || !Compatibles(ida, regreso))))
            return "El itinerario ya no tiene suficientes asientos. Vuelve a buscar vuelos.";
        if (ida.Precio != cotizacion.PrecioIda || regreso?.Precio != cotizacion.PrecioRegreso || ida.MonedaId != cotizacion.Moneda)
            return "Cambió la tarifa. Selecciona de nuevo los vuelos para revisar el importe.";

        Oferta[] tramos = regreso is null ? ida.Tramos : [.. ida.Tramos, .. regreso.Tramos];
        var equipajeElegido = cotizacion.EquipajeElegido;
        if (equipajeElegido is null || equipajeElegido.Length != pasajeros.Count ||
            equipajeElegido.Any(p => p.Length != tramos.Length) || pasajeros.Any(p => p.Tramos.Count != tramos.Length))
            return "Revisa los pasajeros y los servicios en todos los tramos.";
        await inventario.LiberarVencidas(tramos.Select(t => t.Vuelo).ToArray(), ct);
        var opcionesEquipaje = await inventario.Equipaje(ida.Moneda, ct);
        var servicios = new ServiciosDeBoleto[tramos.Length][];
        var tramosIda = ida.Tramos.Length;
        for (var tramo = 0; tramo < tramos.Length; tramo++)
        {
            var cabina = await inventario.Cabina(tramos[tramo], ct);
            var elecciones = pasajeros.Select(p => p.Tramos[tramo].Asiento).ToArray();
            var asientos = AsignacionDeAsientos.Asignar(cabina, elecciones);
            if (asientos is null)
                return "Uno o más asientos dejaron de estar disponibles. Revisa la asignación.";

            servicios[tramo] = new ServiciosDeBoleto[pasajeros.Count];
            for (var i = 0; i < pasajeros.Count; i++)
            {
                var idEquipaje = equipajeElegido[i][tramo];
                var equipaje = opcionesEquipaje.FirstOrDefault(e => e.Id == idEquipaje);
                if (idEquipaje.HasValue && (equipaje is null || !cotizacion.Equipajes.Contains(equipaje)))
                    return "Cambió el precio o la disponibilidad del equipaje. Selecciona de nuevo los vuelos.";

                var suplemento = elecciones[i] == 0 ? 0 : AsignacionDeAsientos.Suplemento(tramos[tramo].Precio, asientos[i]);
                servicios[tramo][i] = new ServiciosDeBoleto(asientos[i].Id, suplemento, equipaje,
                    cotizacion.CobraEquipaje(tramo, tramosIda));
            }
        }
        var extras = servicios.SelectMany(t => t).ToArray();
        var asientosTotal = extras.Sum(s => s.Suplemento);
        if (asientosTotal != datos.ImporteAsientos)
            return "Revisa el importe actualizado de los asientos antes de pagar.";

        if (TasaAMxn(ida.Moneda) is not decimal tasa)
            return "No hay un tipo de cambio configurado para pagar este itinerario en pesos.";

        var transporteMxn = 0m;
        if (datos.IdTipoTransporteLlegada is int idTransporte)
        {
            var transportes = await TransporteLlegada(ida.Tramos[^1], pasajeros.Count, ct);
            if (transportes.FirstOrDefault(t => t.Id == idTransporte)?.ImporteEnPesos(pasajeros.Count) is not decimal cotizado)
                return "El transporte seleccionado no tiene un precio disponible en pesos. Elige otra opción.";

            transporteMxn = cotizado;
        }

        var totalMxn = ImportesDeCompra.EnPesos(tramos.Sum(t => t.Precio) * pasajeros.Count, tasa)
            + ImportesDeCompra.EnPesos(extras.Sum(s => s.ImporteEquipaje ?? 0), tasa)
            + ImportesDeCompra.EnPesos(asientosTotal, tasa) + transporteMxn;
        if (totalMxn != datos.TotalMostradoMxn)
            return "El importe cambió. Revisa el total actualizado en pesos antes de volver a confirmar.";

        var monedaMxn = motor.UsaPostgreSql
            ? await motor.Postgres.Monedas.Where(m => m.Estatus == Activo && m.CodigoISO3 == "MXN")
                .Select(m => m.IdMoneda).SingleOrDefaultAsync(ct)
            : await motor.Sql.Monedas.Where(m => m.Estatus == Activo && m.CodigoISO3 == "MXN")
                .Select(m => m.IdMoneda).SingleOrDefaultAsync(ct);
        if (monedaMxn == 0)
            return "La base seleccionada necesita tener activa la moneda MXN para registrar el pago.";

        var tipoCliente = config["Aeropuerto:TipoClienteWeb"] ?? "Individual";
        var error = motor.UsaPostgreSql
            ? await GuardarPostgres(motor.Postgres, cotizacion.Referencia, cuenta, pasajeros, tramos, servicios, tipoCliente, metodoDePago, totalMxn, monedaMxn, ct)
            : await GuardarSql(motor.Sql, cotizacion.Referencia, cuenta, pasajeros, tramos, servicios, tipoCliente, metodoDePago, totalMxn, monedaMxn, ct);
        if (error is null)
            await transaccion.CommitAsync(ct);
        return error;
    }

    private sealed record ServiciosDeBoleto(int Asiento, decimal Suplemento, EquipajeContratable? Equipaje, bool CobraEquipaje)
    {
        public decimal? ImporteEquipaje => Equipaje is null ? null : CobraEquipaje ? Equipaje.Precio : 0;
    }

    private static int IndiceDelTitular(List<PasajeroDeCompra> pasajeros, string nombres, string apellidos, DateOnly? nacimiento) =>
        pasajeros.FindIndex(p => (nacimiento is null || nacimiento == p.FechaNacimiento) &&
            string.Equals(p.Nombres.Trim(), nombres, StringComparison.OrdinalIgnoreCase) &&
            string.Equals(p.Apellidos.Trim(), apellidos, StringComparison.OrdinalIgnoreCase));

    private static async Task<string?> GuardarSql(Sql.AeropuertoSqlServerContext db,
        string referencia, Acceso.Cuenta cuenta, List<PasajeroDeCompra> pasajeros, Oferta[] tramos,
        ServiciosDeBoleto[][] servicios, string clienteWeb, string metodoPago, decimal totalMxn, int monedaMxn, CancellationToken ct)
    {
        var tipo = await db.TiposDeClientes.Where(t => t.Estatus == Activo && t.Nombre == clienteWeb)
            .Select(t => t.IdTipoCliente).SingleOrDefaultAsync(ct);
        var metodo = await db.TiposDePagos.Where(t => t.Estatus == Activo && t.Nombre == metodoPago)
            .Select(t => t.IdTipoPago).SingleOrDefaultAsync(ct);
        if (tipo == 0 || metodo == 0)
            return "Falta asociar el tipo de cliente o el método de pago en esta base.";

        var cliente = await db.Clientes.FirstOrDefaultAsync(c => c.Estatus == Activo &&
            c.CreadoPor == cuenta.Id && c.Correo == cuenta.Correo, ct)
            ?? new Sql.Clientes { NombreCompleto = cuenta.Nombre, Correo = cuenta.Correo, IdTipoCliente = tipo, CreadoPor = cuenta.Id };
        var pago = new Sql.Pagos
        {
            CreadoPor = cuenta.Id, FechaHoraPago = MotorDeDatos.Ahora, IdTipoPago = metodo, IdMoneda = monedaMxn,
            Monto = totalMxn,
            Referencia = referencia, EstadoPago = "CONFIRMADO", EsSimulado = true
        };
        var perfil = await db.Pasajeros.SingleOrDefaultAsync(p => p.IdUsuario == cuenta.Id && p.Estatus == Activo, ct);
        var viajeros = pasajeros.Select(p => new Sql.Pasajeros
        {
            Nombres = p.Nombres.Trim(), Apellidos = p.Apellidos.Trim(), FechaNacimiento = p.FechaNacimiento,
            Telefono = p.Telefono.Trim(), Correo = p.Correo.Trim(), CreadoPor = cuenta.Id
        }).ToArray();
        if (perfil is not null && IndiceDelTitular(pasajeros, perfil.Nombres, perfil.Apellidos, perfil.FechaNacimiento) is >= 0 and var indice)
        {
            var titular = viajeros[indice];
            if (perfil.FechaNacimiento != titular.FechaNacimiento || perfil.Telefono != titular.Telefono || perfil.Correo != titular.Correo)
            {
                perfil.FechaNacimiento = titular.FechaNacimiento;
                perfil.Telefono = titular.Telefono;
                perfil.Correo = titular.Correo;
                perfil.ModificadoPor = cuenta.Id;
                perfil.FechaModificacion = MotorDeDatos.Ahora;
            }
            viajeros[indice] = perfil;
        }
        for (var tramo = 0; tramo < tramos.Length; tramo++)
        {
            var oferta = tramos[tramo];
            var venta = new Sql.Ventas { IdClienteNavigation = cliente, FechaHoraVenta = MotorDeDatos.Ahora, CreadoPor = cuenta.Id };
            var segmento = new Sql.VentasDeBoletos
            {
                CreadoPor = cuenta.Id, IdVuelo = oferta.Vuelo, IdPagoNavigation = pago, IdVentaNavigation = venta
            };

            for (var i = 0; i < viajeros.Length; i++)
            {
                var seleccion = servicios[tramo][i];
                var equipaje = seleccion.Equipaje;
                db.Add(new Sql.Boletos
                {
                    CreadoPor = cuenta.Id, IdPasajeroNavigation = viajeros[i], IdVentaBoletoNavigation = segmento,
                    IdTarifaVuelo = oferta.Tarifa, CodigoBoleto = "BW-" + Guid.NewGuid().ToString("N").ToUpperInvariant(),
                    FechaEmision = MotorDeDatos.Ahora, PrecioPactado = oferta.Precio + seleccion.Suplemento,
                    IdAsiento = seleccion.Asiento,
                    IdTipoEquipajeReserva = equipaje?.Id, PesoEquipajeReservaKg = equipaje?.Peso, ImporteEquipajeReserva = seleccion.ImporteEquipaje
                });
            }
        }
        await db.SaveChangesAsync(ct);
        return null;
    }

    private static async Task<string?> GuardarPostgres(Pg.AeropuertoPostgreSqlContext db,
        string referencia, Acceso.Cuenta cuenta, List<PasajeroDeCompra> pasajeros, Oferta[] tramos,
        ServiciosDeBoleto[][] servicios, string clienteWeb, string metodoPago, decimal totalMxn, int monedaMxn, CancellationToken ct)
    {
        var tipo = await db.TiposDeClientes.Where(t => t.Estatus == Activo && t.Nombre == clienteWeb)
            .Select(t => t.IdTipoCliente).SingleOrDefaultAsync(ct);
        var metodo = await db.TiposDePagos.Where(t => t.Estatus == Activo && t.Nombre == metodoPago)
            .Select(t => t.IdTipoPago).SingleOrDefaultAsync(ct);
        if (tipo == 0 || metodo == 0)
            return "Falta asociar el tipo de cliente o el método de pago en esta base.";

        var cliente = await db.Clientes.FirstOrDefaultAsync(c => c.Estatus == Activo &&
            c.CreadoPor == cuenta.Id && c.Correo == cuenta.Correo, ct)
            ?? new Pg.Clientes { NombreCompleto = cuenta.Nombre, Correo = cuenta.Correo, IdTipoCliente = tipo, CreadoPor = cuenta.Id };
        var pago = new Pg.Pagos
        {
            CreadoPor = cuenta.Id, FechaHoraPago = MotorDeDatos.Ahora, IdTipoPago = metodo, IdMoneda = monedaMxn,
            Monto = totalMxn,
            Referencia = referencia, EstadoPago = "CONFIRMADO", EsSimulado = true
        };
        var perfil = await db.Pasajeros.SingleOrDefaultAsync(p => p.IdUsuario == cuenta.Id && p.Estatus == Activo, ct);
        var viajeros = pasajeros.Select(p => new Pg.Pasajeros
        {
            Nombres = p.Nombres.Trim(), Apellidos = p.Apellidos.Trim(), FechaNacimiento = p.FechaNacimiento,
            Telefono = p.Telefono.Trim(), Correo = p.Correo.Trim(), CreadoPor = cuenta.Id
        }).ToArray();
        if (perfil is not null && IndiceDelTitular(pasajeros, perfil.Nombres, perfil.Apellidos, perfil.FechaNacimiento) is >= 0 and var indice)
        {
            var titular = viajeros[indice];
            if (perfil.FechaNacimiento != titular.FechaNacimiento || perfil.Telefono != titular.Telefono || perfil.Correo != titular.Correo)
            {
                perfil.FechaNacimiento = titular.FechaNacimiento;
                perfil.Telefono = titular.Telefono;
                perfil.Correo = titular.Correo;
                perfil.ModificadoPor = cuenta.Id;
                perfil.FechaModificacion = MotorDeDatos.Ahora;
            }
            viajeros[indice] = perfil;
        }
        for (var tramo = 0; tramo < tramos.Length; tramo++)
        {
            var oferta = tramos[tramo];
            var venta = new Pg.Ventas { IdClienteNavigation = cliente, FechaHoraVenta = MotorDeDatos.Ahora, CreadoPor = cuenta.Id };
            var segmento = new Pg.VentasDeBoletos
            {
                CreadoPor = cuenta.Id, IdVuelo = oferta.Vuelo, IdPagoNavigation = pago, IdVentaNavigation = venta
            };

            for (var i = 0; i < viajeros.Length; i++)
            {
                var seleccion = servicios[tramo][i];
                var equipaje = seleccion.Equipaje;
                db.Add(new Pg.Boletos
                {
                    CreadoPor = cuenta.Id, IdPasajeroNavigation = viajeros[i], IdVentaBoletoNavigation = segmento,
                    IdTarifaVuelo = oferta.Tarifa, CodigoBoleto = "BW-" + Guid.NewGuid().ToString("N").ToUpperInvariant(),
                    FechaEmision = MotorDeDatos.Ahora, PrecioPactado = oferta.Precio + seleccion.Suplemento,
                    IdAsiento = seleccion.Asiento,
                    IdTipoEquipajeReserva = equipaje?.Id, PesoEquipajeReservaKg = equipaje?.Peso, ImporteEquipajeReserva = seleccion.ImporteEquipaje
                });
            }
        }
        await db.SaveChangesAsync(ct);
        return null;
    }
}
