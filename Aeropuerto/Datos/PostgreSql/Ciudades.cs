using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class Ciudades
{
    public int IdCiudad { get; set; }

    public int IdEstado { get; set; }

    public string Nombre { get; set; } = null!;

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual ICollection<Aeropuertos> Aeropuertos { get; set; } = new List<Aeropuertos>();

    public virtual ICollection<CodigosPostales> CodigosPostales { get; set; } = new List<CodigosPostales>();

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Estados IdEstadoNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<ParadasDeTransportes> ParadasDeTransportes { get; set; } = new List<ParadasDeTransportes>();
}
