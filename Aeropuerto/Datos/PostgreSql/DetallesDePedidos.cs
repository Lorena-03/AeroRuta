using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Distribuye una compra entre tiendas. El reparto de unidades por producto necesita una decision posterior; esta tabla registra el destino global de cada compra.
/// </summary>
public partial class DetallesDePedidos
{
    public int IdDetallePedido { get; set; }

    public int IdTienda { get; set; }

    public int IdCompraProducto { get; set; }

    public DateTime FechaHoraAsignacion { get; set; }

    public decimal? ImporteAsignado { get; set; }

    public string? Observaciones { get; set; }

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

    public virtual Tiendas IdTiendaNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
