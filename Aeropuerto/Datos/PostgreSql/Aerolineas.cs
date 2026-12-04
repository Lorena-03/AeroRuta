using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class Aerolineas
{
    public int IdAerolinea { get; set; }

    public string Nombre { get; set; } = null!;

    public string CodigoIATA { get; set; } = null!;

    public string CodigoICAO { get; set; } = null!;

    public string? Telefono { get; set; }

    public string? Correo { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual ICollection<ConveniosDeAgenciasConAerolineas> ConveniosDeAgenciasConAerolineas { get; set; } = new List<ConveniosDeAgenciasConAerolineas>();

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<OperacionesDeAerolineasEnTerminales> OperacionesDeAerolineasEnTerminales { get; set; } = new List<OperacionesDeAerolineasEnTerminales>();

    public virtual ICollection<Vuelos> Vuelos { get; set; } = new List<Vuelos>();
}
