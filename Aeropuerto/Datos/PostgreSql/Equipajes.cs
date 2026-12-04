using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Una fila por maleta, mochila o pieza de equipaje personal presentada en un check-in. Pasajero y vuelo se obtienen del check-in y su boleto; no duplicar IdPasajero.
/// </summary>
public partial class Equipajes
{
    public int IdEquipaje { get; set; }

    public int IdCheckIn { get; set; }

    public int IdTipoEquipaje { get; set; }

    public string Etiqueta { get; set; } = null!;

    public decimal PesoKg { get; set; }

    public string ModalidadTransporte { get; set; } = null!;

    public decimal? LargoCm { get; set; }

    public decimal? AnchoCm { get; set; }

    public decimal? AltoCm { get; set; }

    public string? Descripcion { get; set; }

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

    public virtual CheckIns IdCheckInNavigation { get; set; } = null!;

    public virtual TiposDeEquipajes IdTipoEquipajeNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
