using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Servicio de fecha y horario determinados. La tarifa y el servicio deben referirse a la misma ruta. IdPasajero es el beneficiario y puede diferir del titular de la reserva de agencia.
/// </summary>
public partial class ReservasDeTransportes
{
    public int IdReservaTransporte { get; set; }

    public int IdPasajero { get; set; }

    public int IdServicioTransporte { get; set; }

    public int IdTarifaTransporte { get; set; }

    public int? IdReservaAgencia { get; set; }

    public DateTime FechaHoraReserva { get; set; }

    public int CantidadPasajeros { get; set; }

    public string EstadoReserva { get; set; } = null!;

    public decimal PrecioUnitarioPactado { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Pasajeros IdPasajeroNavigation { get; set; } = null!;

    public virtual ReservasDeAgencias? IdReservaAgenciaNavigation { get; set; }

    public virtual ServiciosDeTransportes IdServicioTransporteNavigation { get; set; } = null!;

    public virtual TarifasDeTransportes IdTarifaTransporteNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
