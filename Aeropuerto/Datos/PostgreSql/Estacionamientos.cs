using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class Estacionamientos
{
    public int IdEstacionamiento { get; set; }

    public int IdAeropuerto { get; set; }

    public int IdTipoEstacionamiento { get; set; }

    public string Nombre { get; set; } = null!;

    public string? Ubicacion { get; set; }

    public int CapacidadVehiculos { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual ICollection<AbonosDeEstacionamientos> AbonosDeEstacionamientos { get; set; } = new List<AbonosDeEstacionamientos>();

    public virtual ICollection<AccesosDeEstacionamientos> AccesosDeEstacionamientos { get; set; } = new List<AccesosDeEstacionamientos>();

    public virtual ICollection<ConveniosDeEstacionamientos> ConveniosDeEstacionamientos { get; set; } = new List<ConveniosDeEstacionamientos>();

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Aeropuertos IdAeropuertoNavigation { get; set; } = null!;

    public virtual TiposDeEstacionamientos IdTipoEstacionamientoNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<TarifasDeEstacionamientos> TarifasDeEstacionamientos { get; set; } = new List<TarifasDeEstacionamientos>();

    public virtual ICollection<UsosDeEstacionamientos> UsosDeEstacionamientos { get; set; } = new List<UsosDeEstacionamientos>();
}
