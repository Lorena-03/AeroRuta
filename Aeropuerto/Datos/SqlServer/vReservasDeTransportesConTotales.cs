using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.SqlServer;

public partial class vReservasDeTransportesConTotales
{
    public int IdReservaTransporte { get; set; }

    public int IdPasajero { get; set; }

    public int IdServicioTransporte { get; set; }

    public int IdTarifaTransporte { get; set; }

    public int? IdReservaAgencia { get; set; }

    public DateTime FechaHoraReserva { get; set; }

    public int CantidadPasajeros { get; set; }

    public string EstadoReserva { get; set; } = null!;

    public decimal PrecioUnitarioPactado { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public int IdMoneda { get; set; }

    public decimal? Total { get; set; }
}
