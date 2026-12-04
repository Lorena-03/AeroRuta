using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Un pago puede cubrir varias VentasDeBoletos. Validar que los importes asignados no excedan el pago.
/// </summary>
public partial class Pagos
{
    public int IdPago { get; set; }

    public int IdTipoPago { get; set; }

    public DateTime FechaHoraPago { get; set; }

    public decimal Monto { get; set; }

    public int IdMoneda { get; set; }

    public string? Referencia { get; set; }

    public string EstadoPago { get; set; } = null!;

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

    public virtual Monedas IdMonedaNavigation { get; set; } = null!;

    public virtual TiposDePagos IdTipoPagoNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<VentasDeBoletos> VentasDeBoletos { get; set; } = new List<VentasDeBoletos>();
}
