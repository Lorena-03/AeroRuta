using System;
using System.Collections;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class vHorariosConCruce
{
    public int? IdHorario { get; set; }

    public string? Nombre { get; set; }

    public TimeOnly? HoraInicio { get; set; }

    public TimeOnly? HoraFin { get; set; }

    public string? Descripcion { get; set; }

    public int? CreadoPor { get; set; }

    public DateTime? FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public string? Estatus { get; set; }

    public BitArray? CruzaMedianoche { get; set; }
}
