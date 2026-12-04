using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class PaquetesDeViajes
{
    public int IdPaqueteViaje { get; set; }

    public int IdAgenciaViaje { get; set; }

    public string Nombre { get; set; } = null!;

    public string? Descripcion { get; set; }

    public decimal Precio { get; set; }

    public int IdMoneda { get; set; }

    public int? DuracionDias { get; set; }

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

    public virtual AgenciasDeViajes IdAgenciaViajeNavigation { get; set; } = null!;

    public virtual Monedas IdMonedaNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<ReservasDeAgencias> ReservasDeAgencias { get; set; } = new List<ReservasDeAgencias>();
}
