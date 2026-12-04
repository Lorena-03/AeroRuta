using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// BaseGravable se declara independiente por impuesto (pueden existir bases distintas en una linea). TasaAplicada es la tasa historica acordada, no depende de la tasa de referencia actual. Importe no se almacena.
/// </summary>
public partial class ImpuestosDeDetallesDeFacturas
{
    public int IdImpuestoDetalleFactura { get; set; }

    public int IdDetalleFactura { get; set; }

    public int IdImpuesto { get; set; }

    public decimal BaseGravable { get; set; }

    public decimal TasaAplicada { get; set; }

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

    public virtual Impuestos IdImpuestoNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
