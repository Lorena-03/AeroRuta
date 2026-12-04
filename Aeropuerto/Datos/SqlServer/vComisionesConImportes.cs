using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.SqlServer;

public partial class vComisionesConImportes
{
    public int IdComisionAgencia { get; set; }

    public int IdConvenioAgenciaAerolinea { get; set; }

    public int IdVentaBoleto { get; set; }

    public DateTime FechaHoraComision { get; set; }

    public decimal PorcentajeAplicado { get; set; }

    public decimal BaseComision { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public int IdMoneda { get; set; }

    public decimal? Importe { get; set; }
}
