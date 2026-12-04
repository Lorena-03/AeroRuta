using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Registro de check-in: identifica el boleto y la identificacion presentada; agrupa equipaje personal en Equipajes. La identificacion debe pertenecer al pasajero del boleto. Documentaciones especiales se vinculan por separado al boleto.
/// </summary>
public partial class CheckIns
{
    public int IdCheckIn { get; set; }

    public int IdBoleto { get; set; }

    public int IdTipoCheckIn { get; set; }

    public DateTime FechaHoraCheckIn { get; set; }

    public string CodigoEmbarque { get; set; } = null!;

    public string? Observaciones { get; set; }

    public int? IdIdentificacionPasajero { get; set; }

    public bool IdentidadVerificada { get; set; }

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

    public virtual ICollection<Equipajes> Equipajes { get; set; } = new List<Equipajes>();

    public virtual Boletos IdBoletoNavigation { get; set; } = null!;

    public virtual IdentificacionesDePasajeros? IdIdentificacionPasajeroNavigation { get; set; }

    public virtual TiposDeCheckIns IdTipoCheckInNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
