using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class ContratosDeTelecomunicaciones
{
    public int IdContratoTelecomunicaciones { get; set; }

    public int IdAeropuerto { get; set; }

    public int IdProveedor { get; set; }

    public string NumeroContrato { get; set; } = null!;

    public DateOnly FechaInicio { get; set; }

    public DateOnly? FechaFin { get; set; }

    public decimal ImporteMensual { get; set; }

    public string? Condiciones { get; set; }

    public int IdMoneda { get; set; }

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

    public virtual Aeropuertos IdAeropuertoNavigation { get; set; } = null!;

    public virtual Monedas IdMonedaNavigation { get; set; } = null!;

    public virtual Proveedores IdProveedorNavigation { get; set; } = null!;

    public virtual ICollection<LineasTelefonicas> LineasTelefonicas { get; set; } = new List<LineasTelefonicas>();

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<RedesDeInternet> RedesDeInternet { get; set; } = new List<RedesDeInternet>();
}
