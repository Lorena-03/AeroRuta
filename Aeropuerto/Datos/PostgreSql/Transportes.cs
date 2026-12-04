using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Cada fila representa un vehiculo.
/// </summary>
public partial class Transportes
{
    public int IdTransporte { get; set; }

    public int IdTipoTransporte { get; set; }

    public string Placa { get; set; } = null!;

    public string? Marca { get; set; }

    public string? Modelo { get; set; }

    public int CapacidadPasajeros { get; set; }

    public string? NumeroEconomico { get; set; }

    public int IdPaisRegistro { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual ICollection<AutorizacionesDeTransportes> AutorizacionesDeTransportes { get; set; } = new List<AutorizacionesDeTransportes>();

    public virtual ICollection<Conductores> Conductores { get; set; } = new List<Conductores>();

    public virtual ICollection<ConveniosDeTransportes> ConveniosDeTransportes { get; set; } = new List<ConveniosDeTransportes>();

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Paises IdPaisRegistroNavigation { get; set; } = null!;

    public virtual TiposDeTransportes IdTipoTransporteNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<ServiciosDeTransportes> ServiciosDeTransportes { get; set; } = new List<ServiciosDeTransportes>();
}
