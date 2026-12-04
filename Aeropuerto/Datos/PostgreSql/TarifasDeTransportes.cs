using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class TarifasDeTransportes
{
    public int IdTarifaTransporte { get; set; }

    public int IdRutaTransporte { get; set; }

    public string Nombre { get; set; } = null!;

    public decimal Precio { get; set; }

    public int IdMoneda { get; set; }

    public DateOnly VigenciaInicio { get; set; }

    public DateOnly? VigenciaFin { get; set; }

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

    public virtual Monedas IdMonedaNavigation { get; set; } = null!;

    public virtual RutasDeTransportes IdRutaTransporteNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<ReservasDeTransportes> ReservasDeTransportes { get; set; } = new List<ReservasDeTransportes>();
}
