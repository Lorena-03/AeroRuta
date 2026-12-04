using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class vNotasDeCreditosConTotales
{
    public int? IdNotaCredito { get; set; }

    public int? IdFactura { get; set; }

    public string? Folio { get; set; }

    public DateTime? FechaHoraEmision { get; set; }

    public string? Motivo { get; set; }

    public int? CreadoPor { get; set; }

    public DateTime? FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public string? Estatus { get; set; }

    public int? IdMoneda { get; set; }

    public decimal? Total { get; set; }
}
