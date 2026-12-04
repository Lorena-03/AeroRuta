using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class NotasDeCreditos
{
    public int IdNotaCredito { get; set; }

    public int IdFactura { get; set; }

    public string Folio { get; set; } = null!;

    public DateTime FechaHoraEmision { get; set; }

    public string Motivo { get; set; } = null!;

    public int CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual Usuarios CreadoPorNavigation { get; set; } = null!;

    public virtual ICollection<DetallesDeNotasDeCreditos> DetallesDeNotasDeCreditos { get; set; } = new List<DetallesDeNotasDeCreditos>();

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual Facturas IdFacturaNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
