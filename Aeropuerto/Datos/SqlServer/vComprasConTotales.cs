using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.SqlServer;

public partial class vComprasConTotales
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

    public decimal? Total { get; set; }
}
