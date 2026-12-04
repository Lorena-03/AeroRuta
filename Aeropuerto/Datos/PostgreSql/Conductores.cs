using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Regla adoptada: se conserva la propuesta de un transporte con varios conductores; no conserva historial de reasignaciones.
/// </summary>
public partial class Conductores
{
    public int IdConductor { get; set; }

    public int IdTransporte { get; set; }

    public string NombreCompleto { get; set; } = null!;

    public string NumeroLicencia { get; set; } = null!;

    public DateOnly VencimientoLicencia { get; set; }

    public string? Telefono { get; set; }

    public int IdPaisEmisor { get; set; }

    public string AutoridadEmisora { get; set; } = null!;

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

    public virtual Paises IdPaisEmisorNavigation { get; set; } = null!;

    public virtual Transportes IdTransporteNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
