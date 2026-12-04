using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Supertipo de VentasDeBoletos y VentasDeProductos. Especializacion disjunta y total al confirmar; BORRADOR es un estado transitorio. No unifica Clientes con Pasajeros.
/// </summary>
public partial class Ventas
{
    public int IdVenta { get; set; }

    public int IdCliente { get; set; }

    public DateTime FechaHoraVenta { get; set; }

    public string EstadoVenta { get; set; } = null!;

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

    public virtual Facturas? Facturas { get; set; }

    public virtual Clientes IdClienteNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual VentasDeBoletos? VentasDeBoletos { get; set; }

    public virtual VentasDeProductos? VentasDeProductos { get; set; }
}
