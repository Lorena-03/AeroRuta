using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Cada tarifa pertenece a un vuelo. PrecioReferencia puede variar: no determina el precio historico pactado de cada boleto. Moneda debe coincidir con la de la factura de la venta.
/// </summary>
public partial class TarifasDeVuelos
{
    public int IdTarifaVuelo { get; set; }

    public int IdVuelo { get; set; }

    public string Nombre { get; set; } = null!;

    public decimal PrecioReferencia { get; set; }

    public int IdMoneda { get; set; }

    public string? Condiciones { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual ICollection<Boletos> Boletos { get; set; } = new List<Boletos>();

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Monedas IdMonedaNavigation { get; set; } = null!;

    public virtual Vuelos IdVueloNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
