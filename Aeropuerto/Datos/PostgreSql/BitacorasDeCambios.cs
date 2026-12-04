using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Cabecera inmutable del evento. TablaAfectada e IdRegistroAfectado son una referencia generica, no una FK universal. No auditar recursivamente esta bitacora.
/// </summary>
public partial class BitacorasDeCambios
{
    public int IdCambio { get; set; }

    public int UsuarioAccion { get; set; }

    public string TablaAfectada { get; set; } = null!;

    public int IdRegistroAfectado { get; set; }

    public string Accion { get; set; } = null!;

    public DateTime FechaHoraAccion { get; set; }

    public string? Motivo { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual ICollection<DetallesDeCambios> DetallesDeCambios { get; set; } = new List<DetallesDeCambios>();

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual Usuarios UsuarioAccionNavigation { get; set; } = null!;
}
