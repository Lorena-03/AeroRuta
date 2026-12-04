using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class vAsientosConComponentes
{
    public int? IdAsiento { get; set; }

    public int? IdAvion { get; set; }

    public int? IdTipoAsiento { get; set; }

    public int? IdClaseVuelo { get; set; }

    public string? Numero { get; set; }

    public int? CreadoPor { get; set; }

    public DateTime? FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public string? Estatus { get; set; }

    public short? Fila { get; set; }

    public string? Letra { get; set; }
}
