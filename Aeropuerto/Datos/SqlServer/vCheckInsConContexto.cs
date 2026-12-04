using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.SqlServer;

public partial class vCheckInsConContexto
{
    public int IdCheckIn { get; set; }

    public int IdBoleto { get; set; }

    public int IdTipoCheckIn { get; set; }

    public DateTime FechaHoraCheckIn { get; set; }

    public string CodigoEmbarque { get; set; } = null!;

    public string? Observaciones { get; set; }

    public int IdIdentificacionPasajero { get; set; }

    public bool IdentidadVerificada { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public int IdVuelo { get; set; }

    public int IdPasajero { get; set; }

    public string NumeroIdentificacion { get; set; } = null!;

    public string TipoIdentificacion { get; set; } = null!;
}
