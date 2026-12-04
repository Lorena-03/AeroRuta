using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class AgentesDeViajes
{
    public int IdAgenteViaje { get; set; }

    public int IdSucursal { get; set; }

    public string NombreCompleto { get; set; } = null!;

    public string? Correo { get; set; }

    public string? Telefono { get; set; }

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

    public virtual Sucursales IdSucursalNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<ReservasDeAgencias> ReservasDeAgencias { get; set; } = new List<ReservasDeAgencias>();
}
