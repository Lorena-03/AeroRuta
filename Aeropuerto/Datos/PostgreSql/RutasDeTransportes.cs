using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Regla adoptada: conexion y cardinalidad con Aeropuertos.
/// </summary>
public partial class RutasDeTransportes
{
    public int IdRutaTransporte { get; set; }

    public int IdAeropuerto { get; set; }

    public string Nombre { get; set; } = null!;

    public string Origen { get; set; } = null!;

    public string Destino { get; set; } = null!;

    public int? DuracionMinutos { get; set; }

    public decimal? DistanciaKm { get; set; }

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

    public virtual Aeropuertos IdAeropuertoNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<ParadasDeTransportes> ParadasDeTransportes { get; set; } = new List<ParadasDeTransportes>();

    public virtual ICollection<ServiciosDeTransportes> ServiciosDeTransportes { get; set; } = new List<ServiciosDeTransportes>();

    public virtual ICollection<TarifasDeTransportes> TarifasDeTransportes { get; set; } = new List<TarifasDeTransportes>();
}
