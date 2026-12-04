using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class AgenciasDeViajes
{
    public int IdAgenciaViaje { get; set; }

    public string Nombre { get; set; } = null!;

    public string? RFC { get; set; }

    public string? Telefono { get; set; }

    public string? Correo { get; set; }

    public string? Direccion { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual ICollection<ConveniosDeAgenciasConAerolineas> ConveniosDeAgenciasConAerolineas { get; set; } = new List<ConveniosDeAgenciasConAerolineas>();

    public virtual ICollection<ConveniosDeTransportes> ConveniosDeTransportes { get; set; } = new List<ConveniosDeTransportes>();

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<PaquetesDeViajes> PaquetesDeViajes { get; set; } = new List<PaquetesDeViajes>();

    public virtual ICollection<Sucursales> Sucursales { get; set; } = new List<Sucursales>();
}
