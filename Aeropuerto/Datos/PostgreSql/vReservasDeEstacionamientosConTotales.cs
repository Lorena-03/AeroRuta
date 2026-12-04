using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class vReservasDeEstacionamientosConTotales
{
    public int? IdReservaEstacionamiento { get; set; }

    public int? IdPasajero { get; set; }

    public int? IdTarifaEstacionamiento { get; set; }

    public int? IdReservaAgencia { get; set; }

    public DateTime? FechaHoraReserva { get; set; }

    public DateTime? EntradaPrevista { get; set; }

    public DateTime? SalidaPrevista { get; set; }

    public string? EstadoReserva { get; set; }

    public decimal? UnidadesCobradas { get; set; }

    public decimal? PrecioUnitarioPactado { get; set; }

    public int? CreadoPor { get; set; }

    public DateTime? FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public string? Estatus { get; set; }

    public int? IdEstacionamiento { get; set; }

    public int? IdMoneda { get; set; }

    public decimal? Total { get; set; }
}
