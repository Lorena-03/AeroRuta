using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class LineasTelefonicas
{
    public int IdLineaTelefonica { get; set; }

    public int IdContratoTelecomunicaciones { get; set; }

    public string NumeroLinea { get; set; } = null!;

    public string TipoLinea { get; set; } = null!;

    public DateOnly FechaActivacion { get; set; }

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

    public virtual ContratosDeTelecomunicaciones IdContratoTelecomunicacionesNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<Telefonos> Telefonos { get; set; } = new List<Telefonos>();
}
