using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.SqlServer;

public partial class vReservasDeAgenciasConTotales
{
    public int IdReservaAgencia { get; set; }

    public int IdPasajero { get; set; }

    public int IdAgenteViaje { get; set; }

    public int? IdPaqueteViaje { get; set; }

    public string Folio { get; set; } = null!;

    public DateTime FechaHoraReserva { get; set; }

    public string EstadoReserva { get; set; } = null!;

    public int IdMoneda { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public decimal? Total { get; set; }
}
