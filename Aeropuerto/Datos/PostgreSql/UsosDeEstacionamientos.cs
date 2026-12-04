using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Regla adoptada: tabla asociativa propuesta entre Pasajeros y Estacionamientos.
/// </summary>
public partial class UsosDeEstacionamientos
{
    public int IdUsoEstacionamiento { get; set; }

    public int IdPasajero { get; set; }

    public int IdEstacionamiento { get; set; }

    public string PlacaVehiculo { get; set; } = null!;

    public DateTime FechaHoraEntrada { get; set; }

    public DateTime? FechaHoraSalida { get; set; }

    public decimal? ImporteCobrado { get; set; }

    public int IdMoneda { get; set; }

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

    public virtual Estacionamientos IdEstacionamientoNavigation { get; set; } = null!;

    public virtual Monedas IdMonedaNavigation { get; set; } = null!;

    public virtual Pasajeros IdPasajeroNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
