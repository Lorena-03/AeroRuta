using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class Terminales
{
    public int IdTerminal { get; set; }

    public int IdAeropuerto { get; set; }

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

    public virtual ICollection<Aduanas> Aduanas { get; set; } = new List<Aduanas>();

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Aeropuertos IdAeropuertoNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<OperacionesDeAerolineasEnTerminales> OperacionesDeAerolineasEnTerminales { get; set; } = new List<OperacionesDeAerolineasEnTerminales>();

    public virtual ICollection<PuntosDeAcceso> PuntosDeAcceso { get; set; } = new List<PuntosDeAcceso>();

    public virtual ICollection<Salas> Salas { get; set; } = new List<Salas>();

    public virtual ICollection<Telefonos> Telefonos { get; set; } = new List<Telefonos>();
}
