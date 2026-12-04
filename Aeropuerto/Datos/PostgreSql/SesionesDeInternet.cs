using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

/// <summary>
/// Regla adoptada: cardinalidad Clientes 1:N SesionesDeInternet. Validar que politica y punto de acceso pertenezcan a la misma red.
/// </summary>
public partial class SesionesDeInternet
{
    public int IdSesionInternet { get; set; }

    public int IdCliente { get; set; }

    public int IdPuntoAcceso { get; set; }

    public int IdPoliticaAcceso { get; set; }

    public DateTime FechaHoraInicio { get; set; }

    public DateTime? FechaHoraFin { get; set; }

    public string? DireccionIP { get; set; }

    public string? MACDispositivo { get; set; }

    public decimal ConsumoMB { get; set; }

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

    public virtual Clientes IdClienteNavigation { get; set; } = null!;

    public virtual PoliticasDeAccesos IdPoliticaAccesoNavigation { get; set; } = null!;

    public virtual PuntosDeAcceso IdPuntoAccesoNavigation { get; set; } = null!;

    public virtual Usuarios? ModificadoPorNavigation { get; set; }
}
