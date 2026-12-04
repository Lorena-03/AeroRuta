using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Historial confirmado. Al cambiar la puerta, cerrar la asignacion anterior e insertar otra. Evitar asignaciones simultaneas incompatibles mediante aplicacion o trigger.
/// </summary>
public partial class AsignacionesDePuertas
{
    public int IdAsignacionPuerta { get; set; }

    public int IdVuelo { get; set; }

    public int IdPuerta { get; set; }

    public DateTime FechaHoraInicio { get; set; }

    public DateTime? FechaHoraFin { get; set; }

    public string? MotivoCambio { get; set; }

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

    public virtual Puertas IdPuertaNavigation { get; set; } = null!;

    public virtual Vuelos IdVueloNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
