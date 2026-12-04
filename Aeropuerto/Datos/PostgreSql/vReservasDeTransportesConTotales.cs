using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class vReservasDeTransportesConTotales
{
    public int? IdReservaTransporte { get; set; }

    public int? IdPasajero { get; set; }

    public int? IdServicioTransporte { get; set; }

    public int? IdTarifaTransporte { get; set; }

    public int? IdReservaAgencia { get; set; }

    public DateTime? FechaHoraReserva { get; set; }

    public int? CantidadPasajeros { get; set; }

    public string? EstadoReserva { get; set; }

    public decimal? PrecioUnitarioPactado { get; set; }

    public int? CreadoPor { get; set; }

    public DateTime? FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public string? Estatus { get; set; }

    public int? IdMoneda { get; set; }

    public decimal? Total { get; set; }
}
