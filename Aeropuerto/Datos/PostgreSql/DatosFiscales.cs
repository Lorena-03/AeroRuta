using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class DatosFiscales
{
    public int IdDatosFiscales { get; set; }

    public string RFC { get; set; } = null!;

    public string RazonSocial { get; set; } = null!;

    public string? DireccionFiscal { get; set; }

    public string? CodigoPostal { get; set; }

    public string? CorreoFacturacion { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual ICollection<Clientes> Clientes { get; set; } = new List<Clientes>();

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual ICollection<Facturas> Facturas { get; set; } = new List<Facturas>();

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<Pasajeros> Pasajeros { get; set; } = new List<Pasajeros>();
}
