using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Regla adoptada: se propone Boletos 1:N PolizasDeSeguros; conexion confirmada, cardinalidad pendiente.
/// </summary>
public partial class PolizasDeSeguros
{
    public int IdPolizaSeguro { get; set; }

    public int IdBoleto { get; set; }

    public int IdAseguradora { get; set; }

    public string NumeroPoliza { get; set; } = null!;

    public DateTime VigenciaInicio { get; set; }

    public DateTime VigenciaFin { get; set; }

    public string? Cobertura { get; set; }

    public decimal Prima { get; set; }

    public int IdMoneda { get; set; }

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

    public virtual Aseguradoras IdAseguradoraNavigation { get; set; } = null!;

    public virtual Boletos IdBoletoNavigation { get; set; } = null!;

    public virtual Monedas IdMonedaNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
