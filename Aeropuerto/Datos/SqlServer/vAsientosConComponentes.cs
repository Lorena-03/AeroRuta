using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.SqlServer;

public partial class vAsientosConComponentes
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

    public short? Fila { get; set; }

    public string? Letra { get; set; }
}
