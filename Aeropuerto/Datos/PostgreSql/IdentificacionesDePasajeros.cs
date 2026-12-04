using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Datos de identificacion personal independientes del equipaje y de mascotas o paquetes. Una identificacion puede presentarse en varios check-ins del mismo pasajero; no repetir sus atributos en cada check-in.
/// </summary>
public partial class IdentificacionesDePasajeros
{
    public int IdIdentificacionPasajero { get; set; }

    public int IdPasajero { get; set; }

    public int IdTipoIdentificacion { get; set; }

    public int IdPaisEmisor { get; set; }

    public string? AutoridadEmisora { get; set; }

    public string NumeroIdentificacion { get; set; } = null!;

    public DateOnly? FechaExpedicion { get; set; }

    public DateOnly? FechaVencimiento { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual ICollection<CheckIns> CheckIns { get; set; } = new List<CheckIns>();

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Paises IdPaisEmisorNavigation { get; set; } = null!;

    public virtual Pasajeros IdPasajeroNavigation { get; set; } = null!;

    public virtual TiposDeIdentificaciones IdTipoIdentificacionNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
