using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Catalogo de documentaciones especiales: mascotas, instrumentos y paquetes grandes. No clasifica pasaportes ni identificaciones personales.
/// </summary>
public partial class TiposDeDocumentaciones
{
    public int IdTipoDocumentacion { get; set; }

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

    public virtual ICollection<Documentaciones> Documentaciones { get; set; } = new List<Documentaciones>();

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
