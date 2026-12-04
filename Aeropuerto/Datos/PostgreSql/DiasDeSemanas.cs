using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Numero ISO: lunes=1 a domingo=7. Cada fila representa un dia; no guardar una lista en Horarios.
/// </summary>
public partial class DiasDeSemanas
{
    public int IdDiaSemana { get; set; }

    public short Numero { get; set; }

    public string Nombre { get; set; } = null!;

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

    public virtual ICollection<HorariosDias> HorariosDias { get; set; } = new List<HorariosDias>();

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
