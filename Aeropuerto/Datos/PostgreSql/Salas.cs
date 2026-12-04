using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class Salas
{
    public int IdSala { get; set; }

    public int IdTerminal { get; set; }

    public string Nombre { get; set; } = null!;

    public int Capacidad { get; set; }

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

    public virtual Terminales IdTerminalNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<Puertas> Puertas { get; set; } = new List<Puertas>();

    public virtual ICollection<Vuelos> Vuelos { get; set; } = new List<Vuelos>();
}
