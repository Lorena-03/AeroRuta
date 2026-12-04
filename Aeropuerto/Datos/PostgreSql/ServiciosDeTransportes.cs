using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Viaje en fecha y horario determinados. Regla adoptada para las cardinalidades con Transportes y RutasDeTransportes.
/// </summary>
public partial class ServiciosDeTransportes
{
    public int IdServicioTransporte { get; set; }

    public int IdTransporte { get; set; }

    public int IdRutaTransporte { get; set; }

    public DateTime SalidaProgramada { get; set; }

    public DateTime? LlegadaProgramada { get; set; }

    public string EstadoServicio { get; set; } = null!;

    public string? Observaciones { get; set; }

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

    public virtual RutasDeTransportes IdRutaTransporteNavigation { get; set; } = null!;

    public virtual Transportes IdTransporteNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<ReservasDeTransportes> ReservasDeTransportes { get; set; } = new List<ReservasDeTransportes>();
}
