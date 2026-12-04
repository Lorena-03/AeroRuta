using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class DetallesDeComprasDeProductos
{
    public int IdDetalleCompraProducto { get; set; }

    public int IdCompraProducto { get; set; }

    public int IdProducto { get; set; }

    public decimal Cantidad { get; set; }

    public decimal CostoUnitario { get; set; }

    public decimal Descuento { get; set; }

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

    public virtual ComprasDeProductos IdCompraProductoNavigation { get; set; } = null!;

    public virtual Productos IdProductoNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
