using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class vImportesDeDetallesDeFacturas
{
    public int? IdDetalleFactura { get; set; }

    public int? IdFactura { get; set; }

    public int? NumeroLinea { get; set; }

    public string? Descripcion { get; set; }

    public decimal? Cantidad { get; set; }

    public decimal? PrecioUnitario { get; set; }

    public decimal? Descuento { get; set; }

    public int? CreadoPor { get; set; }

    public DateTime? FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public string? Estatus { get; set; }

    public decimal? SubtotalLinea { get; set; }
}
