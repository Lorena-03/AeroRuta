using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Conexiones confirmadas con Pasajeros y Estacionamientos; no tiene FK a ReservasDeEstacionamientos. REVISAR sus cardinalidades 1:N propuestas.
/// </summary>
public partial class AbonosDeEstacionamientos
{
    public int IdAbonoEstacionamiento { get; set; }

    public int IdPasajero { get; set; }

    public int IdEstacionamiento { get; set; }

    public DateOnly FechaInicio { get; set; }

    public DateOnly FechaFin { get; set; }

    public decimal Importe { get; set; }

    public string NumeroAbono { get; set; } = null!;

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
