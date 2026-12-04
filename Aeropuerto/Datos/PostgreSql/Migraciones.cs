using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Regla adoptada: cardinalidad propuesta Pasajeros 1:N Migraciones.
/// </summary>
public partial class Migraciones
{
    public int IdMigracion { get; set; }

    public int IdPasajero { get; set; }

    public DateTime FechaHoraControl { get; set; }

    public string TipoMovimiento { get; set; } = null!;

    public string Resultado { get; set; } = null!;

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

    public virtual Pasajeros IdPasajeroNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
