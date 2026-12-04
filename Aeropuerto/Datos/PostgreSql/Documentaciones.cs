using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Mascotas, instrumentos y paquetes especiales externos al equipaje personal. Se vinculan al boleto, incluso antes del check-in. No son documentos de identidad. PesoTotalKg corresponde a todas las unidades de la fila.
/// </summary>
public partial class Documentaciones
{
    public int IdDocumentacion { get; set; }

    public int IdBoleto { get; set; }

    public int IdTipoDocumentacion { get; set; }

    public string CodigoDocumentacion { get; set; } = null!;

    public string Descripcion { get; set; } = null!;

    public short Cantidad { get; set; }

    public decimal? PesoTotalKg { get; set; }

    public decimal? LargoCm { get; set; }

    public decimal? AnchoCm { get; set; }

    public decimal? AltoCm { get; set; }

    public bool RequiereAutorizacion { get; set; }

    public string EstadoRevision { get; set; } = null!;

    public string? Observaciones { get; set; }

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

    public virtual Boletos IdBoletoNavigation { get; set; } = null!;

    public virtual TiposDeDocumentaciones IdTipoDocumentacionNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
