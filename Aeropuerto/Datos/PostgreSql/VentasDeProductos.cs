using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Subtipo disjunto de Ventas. Tiendas no se agrega aqui porque esa conexion no fue confirmada; la normalizacion no resuelve por si sola ese alcance operativo.
/// </summary>
public partial class VentasDeProductos
{
    public int IdVentaProducto { get; set; }

    public int IdVenta { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual ICollection<DetallesDeVentasDeProductos> DetallesDeVentasDeProductos { get; set; } = new List<DetallesDeVentasDeProductos>();

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Ventas IdVentaNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
