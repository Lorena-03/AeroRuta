using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Monedas admitidas. Codigos y precision se consideran inmutables una vez usados. La carga futura podra incluir MXN, USD, EUR, CAD y otras monedas.
/// </summary>
public partial class Monedas
{
    public int IdMoneda { get; set; }

    public string CodigoISO3 { get; set; } = null!;

    public string Nombre { get; set; } = null!;

    public short Decimales { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual ICollection<AbonosDeEstacionamientos> AbonosDeEstacionamientos { get; set; } = new List<AbonosDeEstacionamientos>();

    public virtual ICollection<ComprasDeProductos> ComprasDeProductos { get; set; } = new List<ComprasDeProductos>();

    public virtual ICollection<ContratosDeTelecomunicaciones> ContratosDeTelecomunicaciones { get; set; } = new List<ContratosDeTelecomunicaciones>();

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual ICollection<Facturas> Facturas { get; set; } = new List<Facturas>();

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<Pagos> Pagos { get; set; } = new List<Pagos>();

    public virtual ICollection<PaquetesDeViajes> PaquetesDeViajes { get; set; } = new List<PaquetesDeViajes>();

    public virtual ICollection<PolizasDeSeguros> PolizasDeSeguros { get; set; } = new List<PolizasDeSeguros>();

    public virtual ICollection<Productos> Productos { get; set; } = new List<Productos>();

    public virtual ICollection<Puestos> Puestos { get; set; } = new List<Puestos>();

    public virtual ICollection<ReservasDeAgencias> ReservasDeAgencias { get; set; } = new List<ReservasDeAgencias>();

    public virtual ICollection<TarifasDeEstacionamientos> TarifasDeEstacionamientos { get; set; } = new List<TarifasDeEstacionamientos>();

    public virtual ICollection<TarifasDeTransportes> TarifasDeTransportes { get; set; } = new List<TarifasDeTransportes>();

    public virtual ICollection<TarifasDeVuelos> TarifasDeVuelos { get; set; } = new List<TarifasDeVuelos>();

    public virtual ICollection<UsosDeEstacionamientos> UsosDeEstacionamientos { get; set; } = new List<UsosDeEstacionamientos>();
}
