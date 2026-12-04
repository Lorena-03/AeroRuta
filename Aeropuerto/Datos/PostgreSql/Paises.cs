using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class Paises
{
    public int IdPais { get; set; }

    public string Nombre { get; set; } = null!;

    public string CodigoISO2 { get; set; } = null!;

    public string CodigoISO3 { get; set; } = null!;

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual ICollection<Conductores> Conductores { get; set; } = new List<Conductores>();

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual ICollection<Estados> Estados { get; set; } = new List<Estados>();

    public virtual ICollection<IdentificacionesDePasajeros> IdentificacionesDePasajeros { get; set; } = new List<IdentificacionesDePasajeros>();

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<Transportes> Transportes { get; set; } = new List<Transportes>();
}
