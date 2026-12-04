using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Regla adoptada: cardinalidad 1:N propuesta.
/// </summary>
public partial class AccesosDeEstacionamientos
{
    public int IdAccesoEstacionamiento { get; set; }

    public int IdEstacionamiento { get; set; }

    public string Nombre { get; set; } = null!;

    public string TipoAcceso { get; set; } = null!;

    public string? Ubicacion { get; set; }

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

    public virtual Estacionamientos IdEstacionamientoNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
