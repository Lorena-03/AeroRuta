using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class DetallesDeFacturas
{
    public int IdDetalleFactura { get; set; }

    public int IdFactura { get; set; }

    public int NumeroLinea { get; set; }

    public string Descripcion { get; set; } = null!;

    public decimal Cantidad { get; set; }

    public decimal PrecioUnitario { get; set; }

    public decimal Descuento { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual ICollection<DetallesDeNotasDeCreditos> DetallesDeNotasDeCreditos { get; set; } = new List<DetallesDeNotasDeCreditos>();

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Facturas IdFacturaNavigation { get; set; } = null!;

    public virtual ICollection<ImpuestosDeDetallesDeFacturas> ImpuestosDeDetallesDeFacturas { get; set; } = new List<ImpuestosDeDetallesDeFacturas>();

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
