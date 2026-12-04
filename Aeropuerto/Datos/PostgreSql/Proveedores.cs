using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class Proveedores
{
    public int IdProveedor { get; set; }

    public int IdTipoProveedor { get; set; }

    public string RazonSocial { get; set; } = null!;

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

    public virtual ICollection<ComprasDeProductos> ComprasDeProductos { get; set; } = new List<ComprasDeProductos>();

    public virtual ICollection<ContratosDeTelecomunicaciones> ContratosDeTelecomunicaciones { get; set; } = new List<ContratosDeTelecomunicaciones>();

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual TiposDeProveedores IdTipoProveedorNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
