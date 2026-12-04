using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Cada factura pertenece a una venta; una venta confirmada debe tener exactamente una factura. El receptor fiscal es una eleccion de facturacion, no necesariamente los datos actuales del comprador. Consultar vTotalesDeFacturas.
/// </summary>
public partial class Facturas
{
    public int IdFactura { get; set; }

    public int IdDatosFiscales { get; set; }

    public string Folio { get; set; } = null!;

    public DateTime FechaHoraEmision { get; set; }

    public int IdMoneda { get; set; }

    public int IdVenta { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual ICollection<DetallesDeFacturas> DetallesDeFacturas { get; set; } = new List<DetallesDeFacturas>();

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual DatosFiscales IdDatosFiscalesNavigation { get; set; } = null!;

    public virtual Monedas IdMonedaNavigation { get; set; } = null!;

    public virtual Ventas IdVentaNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<NotasDeCreditos> NotasDeCreditos { get; set; } = new List<NotasDeCreditos>();
}
