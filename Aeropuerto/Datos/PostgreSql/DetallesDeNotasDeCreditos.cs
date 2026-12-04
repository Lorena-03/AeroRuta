using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Se acredita una cantidad al precio neto proporcional del detalle original. Descripcion es una observacion libre del abono, no una copia obligatoria de la descripcion facturada. Los abonos no pueden exceder la cantidad original.
/// </summary>
public partial class DetallesDeNotasDeCreditos
{
    public int IdDetalleNotaCredito { get; set; }

    public int IdNotaCredito { get; set; }

    public int IdDetalleFactura { get; set; }

    public decimal Cantidad { get; set; }

    public string? Descripcion { get; set; }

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

    public virtual DetallesDeFacturas IdDetalleFacturaNavigation { get; set; } = null!;

    public virtual NotasDeCreditos IdNotaCreditoNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
