using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class vDocumentacionesConContexto
{
    public int? IdDocumentacion { get; set; }

    public int? IdBoleto { get; set; }

    public int? IdTipoDocumentacion { get; set; }

    public string? CodigoDocumentacion { get; set; }

    public string? Descripcion { get; set; }

    public short? Cantidad { get; set; }

    public decimal? PesoTotalKg { get; set; }

    public decimal? LargoCm { get; set; }

    public decimal? AnchoCm { get; set; }

    public decimal? AltoCm { get; set; }

    public bool? RequiereAutorizacion { get; set; }

    public string? EstadoRevision { get; set; }

    public string? Observaciones { get; set; }

    public int? CreadoPor { get; set; }

    public DateTime? FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public string? Estatus { get; set; }

    public int? IdPasajero { get; set; }

    public int? IdVuelo { get; set; }
}
