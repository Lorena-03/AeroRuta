using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.SqlServer;

public partial class vNotasDeCreditosConTotales
{
    public int IdNotaCredito { get; set; }

    public int IdFactura { get; set; }

    public string Folio { get; set; } = null!;

    public DateTime FechaHoraEmision { get; set; }

    public string Motivo { get; set; } = null!;

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public int IdMoneda { get; set; }

    public decimal? Total { get; set; }
}
