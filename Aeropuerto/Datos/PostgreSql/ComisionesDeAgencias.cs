using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// BaseComision es el importe elegible para comision y no necesariamente el total facturado. PorcentajeAplicado es una condicion historica que puede negociarse por comision.
/// </summary>
public partial class ComisionesDeAgencias
{
    public int IdComisionAgencia { get; set; }

    public int IdConvenioAgenciaAerolinea { get; set; }

    public int IdVentaBoleto { get; set; }

    public DateTime FechaHoraComision { get; set; }

    public decimal PorcentajeAplicado { get; set; }

    public decimal BaseComision { get; set; }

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

    public virtual ConveniosDeAgenciasConAerolineas IdConvenioAgenciaAerolineaNavigation { get; set; } = null!;

    public virtual VentasDeBoletos IdVentaBoletoNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
