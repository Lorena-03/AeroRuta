using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class RegistrosDeAccesos
{
    public int IdRegistroAcceso { get; set; }

    public int IdCredencialEmpleado { get; set; }

    public int IdZonaRestringida { get; set; }

    public DateTime FechaHoraAcceso { get; set; }

    public string TipoMovimiento { get; set; } = null!;

    public string Resultado { get; set; } = null!;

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

    public virtual CredencialesDeEmpleados IdCredencialEmpleadoNavigation { get; set; } = null!;

    public virtual ZonasRestringidas IdZonaRestringidaNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
