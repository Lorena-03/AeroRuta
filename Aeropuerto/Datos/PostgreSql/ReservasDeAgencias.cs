using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Regla adoptada: conexion Pasajeros-ReservasDeAgencias. El paquete es opcional como propuesta.
/// </summary>
public partial class ReservasDeAgencias
{
    public int IdReservaAgencia { get; set; }

    public int IdPasajero { get; set; }

    public int IdAgenteViaje { get; set; }

    public int? IdPaqueteViaje { get; set; }

    public string Folio { get; set; } = null!;

    public DateTime FechaHoraReserva { get; set; }

    public string EstadoReserva { get; set; } = null!;

    public int IdMoneda { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual ICollection<DetallesDeReservas> DetallesDeReservas { get; set; } = new List<DetallesDeReservas>();

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual AgentesDeViajes IdAgenteViajeNavigation { get; set; } = null!;

    public virtual Monedas IdMonedaNavigation { get; set; } = null!;

    public virtual PaquetesDeViajes? IdPaqueteViajeNavigation { get; set; }

    public virtual Pasajeros IdPasajeroNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<ReservasDeEstacionamientos> ReservasDeEstacionamientos { get; set; } = new List<ReservasDeEstacionamientos>();

    public virtual ICollection<ReservasDeTransportes> ReservasDeTransportes { get; set; } = new List<ReservasDeTransportes>();
}
