using Aeropuerto.Models;
using Microsoft.EntityFrameworkCore;

namespace Aeropuerto.Servicios;

internal sealed record SalaDelCatalogo(int Id, int Aeropuerto, string Terminal, string Sala);

internal static class AbordajeDeVuelos
{
    internal static async Task<ILookup<int, SalaDelCatalogo>> Consultar(
        MotorDeDatos motor, IEnumerable<int> aeropuertos, CancellationToken ct)
    {
        var ids = aeropuertos.Distinct().ToArray();
        if (ids.Length == 0)
            return Array.Empty<SalaDelCatalogo>().ToLookup(s => s.Aeropuerto);

        const bool activo = MotorDeDatos.Activo;
        var salas = motor.UsaPostgreSql
            ? await motor.Postgres.Salas.AsNoTracking()
                .Where(s => s.Estatus == activo && s.IdTerminalNavigation.Estatus == activo &&
                    ids.Contains(s.IdTerminalNavigation.IdAeropuerto))
                .OrderBy(s => s.IdTerminal).ThenBy(s => s.IdSala)
                .Select(s => new SalaDelCatalogo(s.IdSala, s.IdTerminalNavigation.IdAeropuerto,
                    s.IdTerminalNavigation.Nombre, s.Nombre)).ToArrayAsync(ct)
            : await motor.Sql.Salas.AsNoTracking()
                .Where(s => s.Estatus == activo && s.IdTerminalNavigation.Estatus == activo &&
                    ids.Contains(s.IdTerminalNavigation.IdAeropuerto))
                .OrderBy(s => s.IdTerminal).ThenBy(s => s.IdSala)
                .Select(s => new SalaDelCatalogo(s.IdSala, s.IdTerminalNavigation.IdAeropuerto,
                    s.IdTerminalNavigation.Nombre, s.Nombre)).ToArrayAsync(ct);

        return salas.ToLookup(s => s.Aeropuerto);
    }

    internal static AbordajeDeVuelo? Resolver(IEnumerable<SalaDelCatalogo> salasDelOrigen,
        int? idSala, int destino, DateTime salida)
    {
        var salas = salasDelOrigen.ToArray();
        var asignada = salas.FirstOrDefault(s => s.Id == idSala);
        if (asignada is not null)
            return new(asignada.Terminal, asignada.Sala, EsPrevisto: false);
        if (salas.Length == 0)
            return null;

        // La ruta y la hora permanecen iguales al materializar una oferta bajo demanda.
        var turno = salida.Ticks / TimeSpan.TicksPerHour + destino;
        var prevista = salas[turno % salas.Length];
        return new(prevista.Terminal, prevista.Sala, EsPrevisto: true);
    }
}
