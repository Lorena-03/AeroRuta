using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.SqlServer;

public partial class ReservasDeEstacionamientos
{
    public int IdReservaEstacionamiento { get; set; }

    public int IdPasajero { get; set; }

    public int IdTarifaEstacionamiento { get; set; }

    public int? IdReservaAgencia { get; set; }

    public DateTime FechaHoraReserva { get; set; }

    public DateTime EntradaPrevista { get; set; }

    public DateTime SalidaPrevista { get; set; }

    public string EstadoReserva { get; set; } = null!;

    public decimal UnidadesCobradas { get; set; }

    public decimal PrecioUnitarioPactado { get; set; }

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

    public virtual Pasajeros IdPasajeroNavigation { get; set; } = null!;

    public virtual ReservasDeAgencias? IdReservaAgenciaNavigation { get; set; }

    public virtual TarifasDeEstacionamientos IdTarifaEstacionamientoNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
