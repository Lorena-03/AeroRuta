using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.SqlServer;

public partial class vVentasFacturadas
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

    public int? IdVentaBoleto { get; set; }

    public int? IdVentaProducto { get; set; }

    public int? IdVuelo { get; set; }

    public int? IdPago { get; set; }

    public string? TipoVenta { get; set; }

    public int? IdFactura { get; set; }

    public int? IdMoneda { get; set; }

    public string? Moneda { get; set; }

    public decimal? Subtotal { get; set; }

    public decimal? TotalImpuestos { get; set; }

    public decimal? Total { get; set; }
}
