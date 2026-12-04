using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class PuntosDeAcceso
{
    public int IdPuntoAcceso { get; set; }

    public int IdRedInternet { get; set; }

    public int IdTerminal { get; set; }

    public string Nombre { get; set; } = null!;

    public string DireccionMAC { get; set; } = null!;

    public string? Ubicacion { get; set; }

    public int CapacidadConexiones { get; set; }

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

    public virtual RedesDeInternet IdRedInternetNavigation { get; set; } = null!;

    public virtual Terminales IdTerminalNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<SesionesDeInternet> SesionesDeInternet { get; set; } = new List<SesionesDeInternet>();
}
