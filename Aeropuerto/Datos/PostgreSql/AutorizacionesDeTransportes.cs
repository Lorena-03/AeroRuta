using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Regla adoptada: conexion con Aeropuertos.
/// </summary>
public partial class AutorizacionesDeTransportes
{
    public int IdAutorizacionTransporte { get; set; }

    public int IdTransporte { get; set; }

    public int IdAeropuerto { get; set; }

    public string NumeroAutorizacion { get; set; } = null!;

    public DateOnly FechaInicio { get; set; }

    public DateOnly FechaFin { get; set; }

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

    public virtual Aeropuertos IdAeropuertoNavigation { get; set; } = null!;

    public virtual Transportes IdTransporteNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
