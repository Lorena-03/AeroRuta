using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class Aeropuertos
{
    public int IdAeropuerto { get; set; }

    public int IdCiudad { get; set; }

    public string Nombre { get; set; } = null!;

    public string CodigoIATA { get; set; } = null!;

    public string CodigoICAO { get; set; } = null!;

    public string? Direccion { get; set; }

    public string? Telefono { get; set; }

    public string ZonaHoraria { get; set; } = null!;

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual ICollection<AutorizacionesDeTransportes> AutorizacionesDeTransportes { get; set; } = new List<AutorizacionesDeTransportes>();

    public virtual ICollection<ContratosDeTelecomunicaciones> ContratosDeTelecomunicaciones { get; set; } = new List<ContratosDeTelecomunicaciones>();

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual ICollection<Empleados> Empleados { get; set; } = new List<Empleados>();

    public virtual ICollection<Estacionamientos> Estacionamientos { get; set; } = new List<Estacionamientos>();

    public virtual Ciudades IdCiudadNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<Pistas> Pistas { get; set; } = new List<Pistas>();

    public virtual ICollection<RutasDeTransportes> RutasDeTransportes { get; set; } = new List<RutasDeTransportes>();

    public virtual ICollection<Sucursales> Sucursales { get; set; } = new List<Sucursales>();

    public virtual ICollection<Terminales> Terminales { get; set; } = new List<Terminales>();

    public virtual ICollection<Tiendas> Tiendas { get; set; } = new List<Tiendas>();

    public virtual ICollection<Vuelos> VuelosIdAeropuertoDestinoNavigation { get; set; } = new List<Vuelos>();

    public virtual ICollection<Vuelos> VuelosIdAeropuertoOrigenNavigation { get; set; } = new List<Vuelos>();

    public virtual ICollection<ZonasRestringidas> ZonasRestringidas { get; set; } = new List<ZonasRestringidas>();
}
