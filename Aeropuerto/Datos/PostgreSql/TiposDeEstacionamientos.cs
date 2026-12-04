using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.
/// </summary>
public partial class TiposDeEstacionamientos
{
    public int IdTipoEstacionamiento { get; set; }

    public string Nombre { get; set; } = null!;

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

    public virtual ICollection<Estacionamientos> Estacionamientos { get; set; } = new List<Estacionamientos>();

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
