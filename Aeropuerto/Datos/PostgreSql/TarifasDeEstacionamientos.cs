using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Regla adoptada: Estacionamientos 1:N TarifasDeEstacionamientos.
/// </summary>
public partial class TarifasDeEstacionamientos
{
    public int IdTarifaEstacionamiento { get; set; }

    public int IdEstacionamiento { get; set; }

    public string Nombre { get; set; } = null!;

    public string UnidadCobro { get; set; } = null!;

    public decimal Importe { get; set; }

    public DateOnly VigenciaInicio { get; set; }

    public DateOnly? VigenciaFin { get; set; }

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

    public virtual Estacionamientos IdEstacionamientoNavigation { get; set; } = null!;

    public virtual Monedas IdMonedaNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<ReservasDeEstacionamientos> ReservasDeEstacionamientos { get; set; } = new List<ReservasDeEstacionamientos>();
}
