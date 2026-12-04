using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Numero identifica un asiento dentro de su avion. No se almacenan componentes derivados Fila/Letra. La clase es fija para el asiento, segun la regla confirmada. No se afirma que un mismo modelo de avion tenga siempre la misma capacidad.
/// </summary>
public partial class Asientos
{
    public int IdAsiento { get; set; }

    public int IdAvion { get; set; }

    public int IdTipoAsiento { get; set; }

    public int IdClaseVuelo { get; set; }

    public string Numero { get; set; } = null!;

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

    public virtual Aviones IdAvionNavigation { get; set; } = null!;

    public virtual ClasesDeVuelos IdClaseVueloNavigation { get; set; } = null!;

    public virtual TiposDeAsientos IdTipoAsientoNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
