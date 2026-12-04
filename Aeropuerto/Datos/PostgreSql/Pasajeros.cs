using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Se conserva DatosFiscales 1:N Pasajeros. Clientes y Pasajeros son independientes.
/// </summary>
public partial class Pasajeros
{
    public int IdPasajero { get; set; }

    public int? IdDatosFiscales { get; set; }

    public string Nombres { get; set; } = null!;

    public string Apellidos { get; set; } = null!;

    public DateOnly? FechaNacimiento { get; set; }

    public string? Correo { get; set; }

    public string? Telefono { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual ICollection<AbonosDeEstacionamientos> AbonosDeEstacionamientos { get; set; } = new List<AbonosDeEstacionamientos>();

    public virtual ICollection<Boletos> Boletos { get; set; } = new List<Boletos>();

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual ICollection<FiltrosDeSeguridad> FiltrosDeSeguridad { get; set; } = new List<FiltrosDeSeguridad>();

    public virtual DatosFiscales? IdDatosFiscalesNavigation { get; set; }

    public virtual ICollection<IdentificacionesDePasajeros> IdentificacionesDePasajeros { get; set; } = new List<IdentificacionesDePasajeros>();

    public virtual ICollection<Migraciones> Migraciones { get; set; } = new List<Migraciones>();

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<MotivosDeViajes> MotivosDeViajes { get; set; } = new List<MotivosDeViajes>();

    public virtual ICollection<ReservasDeAgencias> ReservasDeAgencias { get; set; } = new List<ReservasDeAgencias>();

    public virtual ICollection<ReservasDeEstacionamientos> ReservasDeEstacionamientos { get; set; } = new List<ReservasDeEstacionamientos>();

    public virtual ICollection<ReservasDeTransportes> ReservasDeTransportes { get; set; } = new List<ReservasDeTransportes>();

    public virtual ICollection<UsosDeEstacionamientos> UsosDeEstacionamientos { get; set; } = new List<UsosDeEstacionamientos>();
}
