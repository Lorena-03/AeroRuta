using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Regla adoptada: cardinalidad propuesta RedesDeInternet 1:N PoliticasDeAccesos.
/// </summary>
public partial class PoliticasDeAccesos
{
    public int IdPoliticaAcceso { get; set; }

    public int IdRedInternet { get; set; }

    public string Nombre { get; set; } = null!;

    public int? DuracionMaximaMinutos { get; set; }

    public decimal? VelocidadMaximaMbps { get; set; }

    public bool RequiereAutenticacion { get; set; }

    public string? Descripcion { get; set; }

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

    public virtual RedesDeInternet IdRedInternetNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<SesionesDeInternet> SesionesDeInternet { get; set; } = new List<SesionesDeInternet>();
}
