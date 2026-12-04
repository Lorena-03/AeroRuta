using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Puede comprar o usar internet sin ser pasajero. No tiene FK a Pasajeros.
/// </summary>
public partial class Clientes
{
    public int IdCliente { get; set; }

    public int IdTipoCliente { get; set; }

    public int? IdDatosFiscales { get; set; }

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

    public virtual DatosFiscales? IdDatosFiscalesNavigation { get; set; }

    public virtual TiposDeClientes IdTipoClienteNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<SesionesDeInternet> SesionesDeInternet { get; set; } = new List<SesionesDeInternet>();

    public virtual ICollection<Ventas> Ventas { get; set; } = new List<Ventas>();
}
