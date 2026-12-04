using System.Data;
using Aeropuerto.Models;
using Microsoft.EntityFrameworkCore;
using Pg = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Servicios;

public sealed class ViajesDelCliente(MotorDeDatos motor)
{
    private const bool Activo = MotorDeDatos.Activo;
    private static readonly TimeSpan Apertura = TimeSpan.FromHours(24);
    private static readonly TimeSpan Cierre = TimeSpan.FromHours(1);

    private IQueryable<BoletoComprado> Boletos(int usuario)
    {
        var limite = InventarioDeVuelos.VencidasHasta;
        return motor.UsaPostgreSql
        ? motor.Postgres.Boletos.AsNoTracking()
            .Where(b => b.IdVentaBoletoNavigation.IdVentaNavigation.CreadoPor == usuario &&
                b.IdVentaBoletoNavigation.IdPagoNavigation.CreadoPor == usuario &&
                b.IdVentaBoletoNavigation.IdPagoNavigation.Estatus == Activo &&
                b.IdVentaBoletoNavigation.IdPagoNavigation.IdTipoPagoNavigation.Nombre != "Prueba web" &&
                b.IdVentaBoletoNavigation.IdPagoNavigation.Referencia!.StartsWith(CompraDeVuelos.Prefijo))
            .Select(b => new BoletoComprado
            {
                Id = b.IdBoleto, IdPasajero = b.IdPasajero, Codigo = b.CodigoBoleto,
                Referencia = b.IdVentaBoletoNavigation.IdPagoNavigation.Referencia!,
                Pasajero = b.IdPasajeroNavigation.Nombres + " " + b.IdPasajeroNavigation.Apellidos,
                FechaNacimiento = b.IdPasajeroNavigation.FechaNacimiento,
                Vuelo = b.IdVentaBoletoNavigation.IdVueloNavigation.NumeroVuelo,
                Aerolinea = b.IdVentaBoletoNavigation.IdVueloNavigation.IdAerolineaNavigation.Nombre,
                IdOrigen = b.IdVentaBoletoNavigation.IdVueloNavigation.IdAeropuertoOrigen,
                IdDestino = b.IdVentaBoletoNavigation.IdVueloNavigation.IdAeropuertoDestino,
                IdSala = b.IdVentaBoletoNavigation.IdVueloNavigation.IdSala,
                Origen = b.IdVentaBoletoNavigation.IdVueloNavigation.IdAeropuertoOrigenNavigation.CodigoIATA,
                Destino = b.IdVentaBoletoNavigation.IdVueloNavigation.IdAeropuertoDestinoNavigation.CodigoIATA,
                Salida = b.IdVentaBoletoNavigation.IdVueloNavigation.SalidaProgramada,
                Zona = b.IdVentaBoletoNavigation.IdVueloNavigation.IdAeropuertoOrigenNavigation.ZonaHoraria,
                Precio = b.PrecioPactado, Moneda = b.IdTarifaVueloNavigation.IdMonedaNavigation.CodigoISO3,
                Estatus = b.Estatus, EstadoPago = b.IdVentaBoletoNavigation.IdPagoNavigation.EstadoPago == "PENDIENTE" &&
                    b.IdVentaBoletoNavigation.IdPagoNavigation.FechaHoraPago <= limite
                    ? "VENCIDO" : b.IdVentaBoletoNavigation.IdPagoNavigation.EstadoPago,
                PagoSimulado = b.IdVentaBoletoNavigation.IdPagoNavigation.EsSimulado == true,
                EstadoVuelo = b.IdVentaBoletoNavigation.IdVueloNavigation.EstadoVuelo,
                IdAsiento = b.IdAsiento, Asiento = b.IdAsientoNavigation == null ? null : b.IdAsientoNavigation.Numero,
                Clase = b.IdAsientoNavigation == null ? null : b.IdAsientoNavigation.IdClaseVueloNavigation.Nombre,
                Equipaje = b.EquipajeReserva == null ? null : b.EquipajeReserva.Nombre,
                PesoEquipaje = b.PesoEquipajeReservaKg, PrecioEquipaje = b.ImporteEquipajeReserva,
                Pase = b.CheckIns == null || b.CheckIns.Estatus != Activo ? null : b.CheckIns.CodigoEmbarque
            })
        : motor.Sql.Boletos.AsNoTracking()
            .Where(b => b.IdVentaBoletoNavigation.IdVentaNavigation.CreadoPor == usuario &&
                b.IdVentaBoletoNavigation.IdPagoNavigation.CreadoPor == usuario &&
                b.IdVentaBoletoNavigation.IdPagoNavigation.Estatus == Activo &&
                b.IdVentaBoletoNavigation.IdPagoNavigation.IdTipoPagoNavigation.Nombre != "Prueba web" &&
                b.IdVentaBoletoNavigation.IdPagoNavigation.Referencia!.StartsWith(CompraDeVuelos.Prefijo))
            .Select(b => new BoletoComprado
            {
                Id = b.IdBoleto, IdPasajero = b.IdPasajero, Codigo = b.CodigoBoleto,
                Referencia = b.IdVentaBoletoNavigation.IdPagoNavigation.Referencia!,
                Pasajero = b.IdPasajeroNavigation.Nombres + " " + b.IdPasajeroNavigation.Apellidos,
                FechaNacimiento = b.IdPasajeroNavigation.FechaNacimiento,
                Vuelo = b.IdVentaBoletoNavigation.IdVueloNavigation.NumeroVuelo,
                Aerolinea = b.IdVentaBoletoNavigation.IdVueloNavigation.IdAerolineaNavigation.Nombre,
                IdOrigen = b.IdVentaBoletoNavigation.IdVueloNavigation.IdAeropuertoOrigen,
                IdDestino = b.IdVentaBoletoNavigation.IdVueloNavigation.IdAeropuertoDestino,
                IdSala = b.IdVentaBoletoNavigation.IdVueloNavigation.IdSala,
                Origen = b.IdVentaBoletoNavigation.IdVueloNavigation.IdAeropuertoOrigenNavigation.CodigoIATA,
                Destino = b.IdVentaBoletoNavigation.IdVueloNavigation.IdAeropuertoDestinoNavigation.CodigoIATA,
                Salida = b.IdVentaBoletoNavigation.IdVueloNavigation.SalidaProgramada,
                Zona = b.IdVentaBoletoNavigation.IdVueloNavigation.IdAeropuertoOrigenNavigation.ZonaHoraria,
                Precio = b.PrecioPactado, Moneda = b.IdTarifaVueloNavigation.IdMonedaNavigation.CodigoISO3,
                Estatus = b.Estatus, EstadoPago = b.IdVentaBoletoNavigation.IdPagoNavigation.EstadoPago == "PENDIENTE" &&
                    b.IdVentaBoletoNavigation.IdPagoNavigation.FechaHoraPago <= limite
                    ? "VENCIDO" : b.IdVentaBoletoNavigation.IdPagoNavigation.EstadoPago,
                PagoSimulado = b.IdVentaBoletoNavigation.IdPagoNavigation.EsSimulado == true,
                EstadoVuelo = b.IdVentaBoletoNavigation.IdVueloNavigation.EstadoVuelo,
                IdAsiento = b.IdAsiento, Asiento = b.IdAsientoNavigation == null ? null : b.IdAsientoNavigation.Numero,
                Clase = b.IdAsientoNavigation == null ? null : b.IdAsientoNavigation.IdClaseVueloNavigation.Nombre,
                Equipaje = b.EquipajeReserva == null ? null : b.EquipajeReserva.Nombre,
                PesoEquipaje = b.PesoEquipajeReservaKg, PrecioEquipaje = b.ImporteEquipajeReserva,
                Pase = b.CheckIns == null || b.CheckIns.Estatus != Activo ? null : b.CheckIns.CodigoEmbarque
            });

    }

    public Task<BoletoComprado[]> Listar(int usuario, string? referencia, CancellationToken ct)
    {
        var consulta = Boletos(usuario);
        if (referencia is not null)
            consulta = consulta.Where(b => b.Referencia == referencia);
        return consulta.OrderBy(b => b.Salida).ThenBy(b => b.Codigo).ToArrayAsync(ct);
    }

    public async Task<BoletoComprado?> Buscar(int usuario, int id, CancellationToken ct)
    {
        var boleto = await Boletos(usuario).SingleOrDefaultAsync(b => b.Id == id, ct);
        if (boleto is not null)
        {
            var salas = await AbordajeDeVuelos.Consultar(motor, [boleto.IdOrigen], ct);
            boleto.Abordaje = AbordajeDeVuelos.Resolver(salas[boleto.IdOrigen], boleto.IdSala, boleto.IdDestino, boleto.Salida);
        }
        return boleto;
    }

    public bool PuedeCheckIn(BoletoComprado boleto) => EstadoCheckIn(boleto) is null;

    public string? EstadoCheckIn(BoletoComprado boleto)
    {
        if (boleto.Estatus != Activo || boleto.EstadoVuelo != "PROGRAMADO")
            return "El boleto o el vuelo no está disponible.";
        if (boleto.EstadoPago != "CONFIRMADO")
            return "El check-in se habilita al confirmar el pago.";
        if (boleto.IdAsiento is null)
            return "Se requiere un asiento asignado.";
        if (boleto.Pase is not null)
            return "Check-in realizado.";
        var restante = boleto.Salida - MotorDeDatos.Ahora;
        if (restante > Apertura)
            return "El check-in abre 24 horas antes de la salida.";
        if (restante <= Cierre)
            return "El check-in cerró una hora antes de la salida.";
        return null;
    }

    public async Task<CheckInDeVuelo> PrepararCheckIn(BoletoComprado boleto, FormularioCheckIn datos, CancellationToken ct)
    {
        var internacional = await EsInternacional(boleto, ct);
        if (!internacional)
            return new CheckInDeVuelo(boleto, datos, false, []);

        var paises = motor.UsaPostgreSql
            ? await motor.Postgres.Paises.Where(p => p.Estatus == Activo).OrderBy(p => p.Nombre)
                .Select(p => new OpcionCatalogo(p.IdPais, p.Nombre)).ToArrayAsync(ct)
            : await motor.Sql.Paises.Where(p => p.Estatus == Activo).OrderBy(p => p.Nombre)
                .Select(p => new OpcionCatalogo(p.IdPais, p.Nombre)).ToArrayAsync(ct);
        return new CheckInDeVuelo(boleto, datos, true, paises);
    }

    private async Task<bool> EsInternacional(BoletoComprado boleto, CancellationToken ct)
    {
        var origen = boleto.IdOrigen;
        var destino = boleto.IdDestino;
        var paises = motor.UsaPostgreSql
            ? motor.Postgres.Aeropuertos.Where(a => a.IdAeropuerto == origen || a.IdAeropuerto == destino)
                .Select(a => a.IdCiudadNavigation.IdEstadoNavigation.IdPais)
            : motor.Sql.Aeropuertos.Where(a => a.IdAeropuerto == origen || a.IdAeropuerto == destino)
                .Select(a => a.IdCiudadNavigation.IdEstadoNavigation.IdPais);
        return await paises.Distinct().CountAsync(ct) > 1;
    }

    public async Task<string?> RegistrarCheckIn(int usuario, FormularioCheckIn datos, CancellationToken ct)
    {
        if (!datos.ConfirmaDatos)
            return "Confirma los datos del pasajero antes de realizar el check-in.";

        await using var transaccion = await motor.Base.Database.BeginTransactionAsync(IsolationLevel.Serializable, ct);
        await motor.ConfigurarAuditoria(usuario, ct);
        var boleto = await Boletos(usuario).SingleOrDefaultAsync(b => b.Id == datos.IdBoleto, ct);
        if (boleto is null)
            return "No se encontró el boleto.";
        if (boleto.Pase is not null)
            return null;
        if (EstadoCheckIn(boleto) is { } razon)
            return razon;

        PasaporteDeCheckIn? pasaporte = null;
        if (await EsInternacional(boleto, ct))
        {
            var numero = datos.NumeroPasaporte?.Trim().ToUpperInvariant();
            if (string.IsNullOrWhiteSpace(numero) || numero.Length > 60 ||
                datos.PaisEmisor is not (> 0 and var pais) || datos.Vencimiento is not DateOnly vence)
                return "Escribe el número de pasaporte y selecciona el país emisor y la fecha de vencimiento.";
            var salida = DateOnly.FromDateTime(CompraDeVuelos.HoraLocal(boleto.Salida, boleto.Zona));
            if (vence < salida)
                return "El pasaporte debe estar vigente en la fecha de salida.";

            pasaporte = new PasaporteDeCheckIn(numero, pais, vence);
        }

        var error = motor.UsaPostgreSql
            ? await RegistrarPostgres(boleto, pasaporte, usuario, ct)
            : await RegistrarSql(boleto, pasaporte, usuario, ct);
        if (error is null)
            await transaccion.CommitAsync(ct);
        return error;
    }

    private sealed record PasaporteDeCheckIn(string Numero, int PaisEmisor, DateOnly Vencimiento);

    private static bool DocumentoNoCoincide(DateOnly? expedicion, DateOnly? vencimientoRegistrado, DateOnly vencimientoCapturado) =>
        (expedicion.HasValue && vencimientoCapturado <= expedicion.Value) ||
        (vencimientoRegistrado.HasValue && vencimientoRegistrado.Value != vencimientoCapturado);

    private async Task<string?> RegistrarSql(BoletoComprado boleto, PasaporteDeCheckIn? pasaporte, int usuario, CancellationToken ct)
    {
        var db = motor.Sql;
        if (await db.CheckIns.AnyAsync(c => c.IdBoleto == boleto.Id, ct))
            return "Ya hay un check-in para este boleto. Consulta el estado en Mis vuelos.";

        var tipoWeb = await db.TiposDeCheckIns.Where(t => t.Estatus == Activo && t.Nombre == "Web")
            .Select(t => t.IdTipoCheckIn).SingleOrDefaultAsync(ct);
        if (tipoWeb == 0)
            return "El check-in web debe estar activo en el catálogo.";

        Sql.IdentificacionesDePasajeros? documento = null;
        if (pasaporte is not null)
        {
            var tipoPasaporte = await db.TiposDeIdentificaciones.Where(t => t.Estatus == Activo && t.Nombre == "Pasaporte")
                .Select(t => t.IdTipoIdentificacion).SingleOrDefaultAsync(ct);
            if (tipoPasaporte == 0 || !await db.Paises.AnyAsync(p => p.Estatus == Activo && p.IdPais == pasaporte.PaisEmisor, ct))
                return "Selecciona un país emisor válido y verifica que el tipo Pasaporte esté activo.";

            documento = await db.IdentificacionesDePasajeros.Where(i => i.Estatus == Activo &&
                    i.IdPasajero == boleto.IdPasajero && i.IdTipoIdentificacion == tipoPasaporte &&
                    i.IdPaisEmisor == pasaporte.PaisEmisor && i.NumeroIdentificacion.ToUpper() == pasaporte.Numero)
                .OrderByDescending(i => i.FechaVencimiento == pasaporte.Vencimiento)
                .ThenBy(i => i.FechaVencimiento.HasValue).ThenBy(i => i.IdIdentificacionPasajero)
                .FirstOrDefaultAsync(ct);
            if (documento is null)
            {
                documento = new Sql.IdentificacionesDePasajeros
                {
                    IdPasajero = boleto.IdPasajero, IdTipoIdentificacion = tipoPasaporte, IdPaisEmisor = pasaporte.PaisEmisor,
                    NumeroIdentificacion = pasaporte.Numero, FechaVencimiento = pasaporte.Vencimiento, CreadoPor = usuario
                };
                db.Add(documento);
            }
            else if (DocumentoNoCoincide(documento.FechaExpedicion, documento.FechaVencimiento, pasaporte.Vencimiento))
            {
                return "La fecha de vencimiento no coincide con el pasaporte registrado. Revisa los datos.";
            }
            else if (documento.FechaVencimiento is null)
            {
                documento.FechaVencimiento = pasaporte.Vencimiento;
                documento.ModificadoPor = usuario;
                documento.FechaModificacion = MotorDeDatos.Ahora;
            }
        }

        db.Add(new Sql.CheckIns
        {
            IdBoleto = boleto.Id, IdTipoCheckIn = tipoWeb, IdIdentificacionPasajeroNavigation = documento,
            FechaHoraCheckIn = MotorDeDatos.Ahora, CodigoEmbarque = "AR-" + Guid.NewGuid().ToString("N").ToUpperInvariant(),
            IdentidadVerificada = false, CreadoPor = usuario
        });
        await db.SaveChangesAsync(ct);
        return null;
    }

    private async Task<string?> RegistrarPostgres(BoletoComprado boleto, PasaporteDeCheckIn? pasaporte, int usuario, CancellationToken ct)
    {
        var db = motor.Postgres;
        if (await db.CheckIns.AnyAsync(c => c.IdBoleto == boleto.Id, ct))
            return "Ya hay un check-in para este boleto. Consulta el estado en Mis vuelos.";

        var tipoWeb = await db.TiposDeCheckIns.Where(t => t.Estatus == Activo && t.Nombre == "Web")
            .Select(t => t.IdTipoCheckIn).SingleOrDefaultAsync(ct);
        if (tipoWeb == 0)
            return "El check-in web debe estar activo en el catálogo.";

        Pg.IdentificacionesDePasajeros? documento = null;
        if (pasaporte is not null)
        {
            var tipoPasaporte = await db.TiposDeIdentificaciones.Where(t => t.Estatus == Activo && t.Nombre == "Pasaporte")
                .Select(t => t.IdTipoIdentificacion).SingleOrDefaultAsync(ct);
            if (tipoPasaporte == 0 || !await db.Paises.AnyAsync(p => p.Estatus == Activo && p.IdPais == pasaporte.PaisEmisor, ct))
                return "Selecciona un país emisor válido y verifica que el tipo Pasaporte esté activo.";

            documento = await db.IdentificacionesDePasajeros.Where(i => i.Estatus == Activo &&
                    i.IdPasajero == boleto.IdPasajero && i.IdTipoIdentificacion == tipoPasaporte &&
                    i.IdPaisEmisor == pasaporte.PaisEmisor && i.NumeroIdentificacion.ToUpper() == pasaporte.Numero)
                .OrderByDescending(i => i.FechaVencimiento == pasaporte.Vencimiento)
                .ThenBy(i => i.FechaVencimiento.HasValue).ThenBy(i => i.IdIdentificacionPasajero)
                .FirstOrDefaultAsync(ct);
            if (documento is null)
            {
                documento = new Pg.IdentificacionesDePasajeros
                {
                    IdPasajero = boleto.IdPasajero, IdTipoIdentificacion = tipoPasaporte, IdPaisEmisor = pasaporte.PaisEmisor,
                    NumeroIdentificacion = pasaporte.Numero, FechaVencimiento = pasaporte.Vencimiento, CreadoPor = usuario
                };
                db.Add(documento);
            }
            else if (DocumentoNoCoincide(documento.FechaExpedicion, documento.FechaVencimiento, pasaporte.Vencimiento))
            {
                return "La fecha de vencimiento no coincide con el pasaporte registrado. Revisa los datos.";
            }
            else if (documento.FechaVencimiento is null)
            {
                documento.FechaVencimiento = pasaporte.Vencimiento;
                documento.ModificadoPor = usuario;
                documento.FechaModificacion = MotorDeDatos.Ahora;
            }
        }

        db.Add(new Pg.CheckIns
        {
            IdBoleto = boleto.Id, IdTipoCheckIn = tipoWeb, IdIdentificacionPasajeroNavigation = documento,
            FechaHoraCheckIn = MotorDeDatos.Ahora, CodigoEmbarque = "AR-" + Guid.NewGuid().ToString("N").ToUpperInvariant(),
            IdentidadVerificada = false, CreadoPor = usuario
        });
        await db.SaveChangesAsync(ct);
        return null;
    }
}
