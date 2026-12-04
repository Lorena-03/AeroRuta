using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Subtipo disjunto de Ventas. Una venta agrupa boletos de un vuelo. IdPago referencia el pago que puede cubrir varias ventas. El comprador se obtiene mediante Ventas.IdCliente.
/// </summary>
public partial class VentasDeBoletos
{
    public int IdVentaBoleto { get; set; }

    public int IdVuelo { get; set; }

    public int IdPago { get; set; }

    public int IdVenta { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual ICollection<Boletos> Boletos { get; set; } = new List<Boletos>();

    public virtual ICollection<ComisionesDeAgencias> ComisionesDeAgencias { get; set; } = new List<ComisionesDeAgencias>();

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Pagos IdPagoNavigation { get; set; } = null!;

    public virtual Ventas IdVentaNavigation { get; set; } = null!;

    public virtual Vuelos IdVueloNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
