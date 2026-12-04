using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.SqlServer;

public partial class vEquipajesConContexto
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

    public int IdBoleto { get; set; }

    public int IdPasajero { get; set; }

    public int IdVuelo { get; set; }
}
