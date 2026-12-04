using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Se conserva una ruta por parada; compartir una parada entre rutas requeriria revisar el modelo.
/// </summary>
public partial class ParadasDeTransportes
{
    public int IdParadaTransporte { get; set; }

    public int IdRutaTransporte { get; set; }

    public int IdCiudad { get; set; }

    public string Nombre { get; set; } = null!;

    public string? Direccion { get; set; }

    public short Orden { get; set; }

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

    public virtual Ciudades IdCiudadNavigation { get; set; } = null!;

    public virtual RutasDeTransportes IdRutaTransporteNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
