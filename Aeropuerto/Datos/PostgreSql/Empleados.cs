using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class Empleados
{
    public int IdEmpleado { get; set; }

    public int IdAeropuerto { get; set; }

    public int IdHorario { get; set; }

    public string NumeroEmpleado { get; set; } = null!;

    public string Nombres { get; set; } = null!;

    public string Apellidos { get; set; } = null!;

    public DateOnly FechaContratacion { get; set; }

    public string? Correo { get; set; }

    public string? Telefono { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual CredencialesDeEmpleados? CredencialesDeEmpleados { get; set; }

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual ICollection<EmpleadosPuestos> EmpleadosPuestos { get; set; } = new List<EmpleadosPuestos>();

    public virtual Aeropuertos IdAeropuertoNavigation { get; set; } = null!;

    public virtual Horarios IdHorarioNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<Tiendas> Tiendas { get; set; } = new List<Tiendas>();

    public virtual ICollection<Tripulaciones> Tripulaciones { get; set; } = new List<Tripulaciones>();
}
