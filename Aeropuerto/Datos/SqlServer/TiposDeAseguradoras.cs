using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.SqlServer;

public partial class TiposDeAseguradoras
{
    public int IdTipoAseguradora { get; set; }

    public string Nombre { get; set; } = null!;

    public string? Descripcion { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual ICollection<Aseguradoras> Aseguradoras { get; set; } = new List<Aseguradoras>();

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
