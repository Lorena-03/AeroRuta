using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Regla adoptada: la conexion Empleados-Tiendas se propone como responsable de tienda.
/// </summary>
public partial class Tiendas
{
    public int IdTienda { get; set; }

    public int IdAeropuerto { get; set; }

    public int IdTipoTienda { get; set; }

    public int? IdEmpleadoResponsable { get; set; }

    public string Nombre { get; set; } = null!;

    public string? NumeroLocal { get; set; }

    public string? Ubicacion { get; set; }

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

    public virtual ICollection<DetallesDePedidos> DetallesDePedidos { get; set; } = new List<DetallesDePedidos>();

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Aeropuertos IdAeropuertoNavigation { get; set; } = null!;

    public virtual Empleados? IdEmpleadoResponsableNavigation { get; set; }

    public virtual TiposDeTiendas IdTipoTiendaNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
