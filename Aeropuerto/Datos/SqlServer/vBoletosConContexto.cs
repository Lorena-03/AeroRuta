using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.SqlServer;

public partial class vBoletosConContexto
{
    public int IdBoleto { get; set; }

    public int IdPasajero { get; set; }

    public int IdVentaBoleto { get; set; }

    public int IdTarifaVuelo { get; set; }

    public int? IdAsiento { get; set; }

    public string CodigoBoleto { get; set; } = null!;

    public DateTime FechaEmision { get; set; }

    public decimal PrecioPactado { get; set; }

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public int IdVuelo { get; set; }

    public int IdVenta { get; set; }

    public int IdClienteComprador { get; set; }

    public int? IdFactura { get; set; }

    public int? IdMoneda { get; set; }

    public string? Moneda { get; set; }
}
