using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class Productos
{
    public int IdProducto { get; set; }

    public int IdTipoProducto { get; set; }

    public string Codigo { get; set; } = null!;

    public string Nombre { get; set; } = null!;

    public string? Descripcion { get; set; }

    public string UnidadMedida { get; set; } = null!;

    public decimal PrecioVenta { get; set; }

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

    public virtual ICollection<DetallesDeVentasDeProductos> DetallesDeVentasDeProductos { get; set; } = new List<DetallesDeVentasDeProductos>();

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Monedas IdMonedaNavigation { get; set; } = null!;

    public virtual TiposDeProductos IdTipoProductoNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
