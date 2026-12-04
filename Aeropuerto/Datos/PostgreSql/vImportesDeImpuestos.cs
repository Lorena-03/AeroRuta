using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class vImportesDeImpuestos
{
    public int? IdImpuestoDetalleFactura { get; set; }

    public int? IdDetalleFactura { get; set; }

    public int? IdImpuesto { get; set; }

    public decimal? BaseGravable { get; set; }

    public decimal? TasaAplicada { get; set; }

    public int? CreadoPor { get; set; }

    public DateTime? FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public string? Estatus { get; set; }

    public decimal? Importe { get; set; }
}
