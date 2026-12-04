using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Cada fila asigna un empleado a un vuelo; respeta Tripulaciones N:1 Empleados y N:1 Vuelos.
/// </summary>
public partial class Tripulaciones
{
    public int IdTripulacion { get; set; }

    public int IdEmpleado { get; set; }

    public int IdVuelo { get; set; }

    public string Funcion { get; set; } = null!;

    public DateTime FechaHoraAsignacion { get; set; }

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

    public virtual Empleados IdEmpleadoNavigation { get; set; } = null!;

    public virtual Vuelos IdVueloNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
