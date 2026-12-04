using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.SqlServer;

public partial class Boletos
{
    public int IdBoleto { get; set; }

    public int IdPasajero { get; set; }

    public int IdVentaBoleto { get; set; }

    public int IdTarifaVuelo { get; set; }

    public int? IdAsiento { get; set; }

    public string CodigoBoleto { get; set; } = null!;

    public DateTime FechaEmision { get; set; }

    public decimal PrecioPactado { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual CheckIns? CheckIns { get; set; }

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual ICollection<Documentaciones> Documentaciones { get; set; } = new List<Documentaciones>();

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Asientos? IdAsientoNavigation { get; set; }

    public virtual Pasajeros IdPasajeroNavigation { get; set; } = null!;

    public virtual TarifasDeVuelos IdTarifaVueloNavigation { get; set; } = null!;

    public virtual VentasDeBoletos IdVentaBoletoNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<PolizasDeSeguros> PolizasDeSeguros { get; set; } = new List<PolizasDeSeguros>();
}
