using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class ComprasDeProductos
{
    public int IdCompraProducto { get; set; }

    public int IdProveedor { get; set; }

    public string Folio { get; set; } = null!;

    public DateTime FechaHoraCompra { get; set; }

    public int IdMoneda { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual ICollection<DetallesDeComprasDeProductos> DetallesDeComprasDeProductos { get; set; } = new List<DetallesDeComprasDeProductos>();

    public virtual ICollection<DetallesDePedidos> DetallesDePedidos { get; set; } = new List<DetallesDePedidos>();

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Monedas IdMonedaNavigation { get; set; } = null!;

    public virtual Proveedores IdProveedorNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
