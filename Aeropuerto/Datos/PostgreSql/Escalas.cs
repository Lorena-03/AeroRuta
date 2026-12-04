using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Lugar conserva el nombre de la escala; una FK adicional a Aeropuertos queda como mejora pendiente de confirmar.
/// </summary>
public partial class Escalas
{
    public int IdEscala { get; set; }

    public int IdVuelo { get; set; }

    public short Orden { get; set; }

    public string Lugar { get; set; } = null!;

    public DateTime? LlegadaProgramada { get; set; }

    public DateTime? SalidaProgramada { get; set; }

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

    public virtual Vuelos IdVueloNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
