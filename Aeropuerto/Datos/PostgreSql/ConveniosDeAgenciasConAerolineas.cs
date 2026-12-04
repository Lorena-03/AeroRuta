using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Regla adoptada: confirmar los dos extremos propuestos del convenio.
/// </summary>
public partial class ConveniosDeAgenciasConAerolineas
{
    public int IdConvenioAgenciaAerolinea { get; set; }

    public int IdAgenciaViaje { get; set; }

    public int IdAerolinea { get; set; }

    public DateOnly FechaInicio { get; set; }

    public DateOnly? FechaFin { get; set; }

    public decimal PorcentajeComision { get; set; }

    public string? Condiciones { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual ICollection<ComisionesDeAgencias> ComisionesDeAgencias { get; set; } = new List<ComisionesDeAgencias>();

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Aerolineas IdAerolineaNavigation { get; set; } = null!;

    public virtual AgenciasDeViajes IdAgenciaViajeNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
