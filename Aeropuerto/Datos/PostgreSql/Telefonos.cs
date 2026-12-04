using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Regla adoptada: cardinalidades con LineasTelefonicas y Departamentos.
/// </summary>
public partial class Telefonos
{
    public int IdTelefono { get; set; }

    public int IdLineaTelefonica { get; set; }

    public int IdTerminal { get; set; }

    public int? IdDepartamento { get; set; }

    public string NumeroInventario { get; set; } = null!;

    public string? Extension { get; set; }

    public string? Ubicacion { get; set; }

    public string? MarcaModelo { get; set; }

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

    public virtual Departamentos? IdDepartamentoNavigation { get; set; }

    public virtual LineasTelefonicas IdLineaTelefonicaNavigation { get; set; } = null!;

    public virtual Terminales IdTerminalNavigation { get; set; } = null!;

    public virtual ICollection<Llamadas> Llamadas { get; set; } = new List<Llamadas>();

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
