using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Regla adoptada: Aviones 1:N Vuelos y la conexion directa IdSala. Cada fila representa una salida concreta, no solo un numero recurrente de vuelo.
/// </summary>
public partial class Vuelos
{
    public int IdVuelo { get; set; }

    public int IdAerolinea { get; set; }

    public int IdAeropuertoOrigen { get; set; }

    public int IdAeropuertoDestino { get; set; }

    public int IdAvion { get; set; }

    public int? IdSala { get; set; }

    public string NumeroVuelo { get; set; } = null!;

    public DateTime SalidaProgramada { get; set; }

    public DateTime LlegadaProgramada { get; set; }

    public DateTime? SalidaReal { get; set; }

    public DateTime? LlegadaReal { get; set; }

    public string EstadoVuelo { get; set; } = null!;

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual ICollection<AsignacionesDePuertas> AsignacionesDePuertas { get; set; } = new List<AsignacionesDePuertas>();

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual ICollection<DetallesDeReservas> DetallesDeReservas { get; set; } = new List<DetallesDeReservas>();

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual ICollection<Escalas> Escalas { get; set; } = new List<Escalas>();

    public virtual Aerolineas IdAerolineaNavigation { get; set; } = null!;

    public virtual Aeropuertos IdAeropuertoDestinoNavigation { get; set; } = null!;

    public virtual Aeropuertos IdAeropuertoOrigenNavigation { get; set; } = null!;

    public virtual Aviones IdAvionNavigation { get; set; } = null!;

    public virtual Salas? IdSalaNavigation { get; set; }

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<TarifasDeVuelos> TarifasDeVuelos { get; set; } = new List<TarifasDeVuelos>();

    public virtual ICollection<Tripulaciones> Tripulaciones { get; set; } = new List<Tripulaciones>();

    public virtual ICollection<VentasDeBoletos> VentasDeBoletos { get; set; } = new List<VentasDeBoletos>();
}
