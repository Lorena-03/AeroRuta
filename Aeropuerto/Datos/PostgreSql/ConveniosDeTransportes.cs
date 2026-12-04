using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class ConveniosDeTransportes
{
    public int IdConvenioTransporte { get; set; }

    public int IdTransporte { get; set; }

    public int IdAgenciaViaje { get; set; }

    public DateOnly FechaInicio { get; set; }

    public DateOnly? FechaFin { get; set; }

    public string? Condiciones { get; set; }

    public decimal DescuentoPorcentaje { get; set; }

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

    public virtual AgenciasDeViajes IdAgenciaViajeNavigation { get; set; } = null!;

    public virtual Transportes IdTransporteNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
