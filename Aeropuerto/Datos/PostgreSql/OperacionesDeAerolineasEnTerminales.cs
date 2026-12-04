using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Tabla intermedia entre Terminales y Aerolineas.
/// </summary>
public partial class OperacionesDeAerolineasEnTerminales
{
    public int IdOperacion { get; set; }

    public int IdTerminal { get; set; }

    public int IdAerolinea { get; set; }

    public DateOnly FechaInicio { get; set; }

    public DateOnly? FechaFin { get; set; }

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

    public virtual Aerolineas IdAerolineaNavigation { get; set; } = null!;

    public virtual Terminales IdTerminalNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
