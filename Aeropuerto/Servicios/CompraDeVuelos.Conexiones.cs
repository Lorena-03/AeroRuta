using Aeropuerto.Models;
using Microsoft.EntityFrameworkCore;

namespace Aeropuerto.Servicios;

public sealed partial class CompraDeVuelos
{
    private const int MaxTramos = 5;
    private static readonly TimeSpan EscalaMinima = TimeSpan.FromMinutes(75);
    private static readonly TimeSpan EscalaMaxima = TimeSpan.FromHours(36);

    private async Task<Oferta[]> BuscarConexiones(AeropuertoDeViaje aeropuerto, int destino, DateTime desde, DateTime hasta,
        int? hora, int cantidad, int? aerolinea, CancellationToken ct)
    {
        var origen = aeropuerto.Id;
        var limite = hasta.AddDays(3);
        var vuelos = await LeerSalidas(desde, limite, null, null, paraConexion: true, aerolinea, ct);
        var salidas = vuelos.ToLookup(v => v.Origen);
        var llegadas = vuelos.ToLookup(v => v.Destino);
        var distancias = new Dictionary<int, int> { [destino] = 0 };
        var porVisitar = new Queue<int>();
        porVisitar.Enqueue(destino);
        while (porVisitar.TryDequeue(out var actual) && distancias[actual] < MaxTramos)
        {
            foreach (var entrada in llegadas[actual])
            {
                if (distancias.TryAdd(entrada.Origen, distancias[actual] + 1))
                    porVisitar.Enqueue(entrada.Origen);
            }
        }

        var alternativas = new List<Oferta[]>();
        var camino = new List<Oferta>(MaxTramos);
        var visitados = new HashSet<int> { origen };
        foreach (var vuelo in salidas[origen].Where(v => v.Salida < hasta && v.Destino != destino &&
            (hora is null || HoraLocal(v.Salida, aeropuerto.Zona).Hour == hora)))
            Continuar(vuelo);

        if (alternativas.Count == 0)
            return [];
        var moneda = motor.UsaPostgreSql
            ? await motor.Postgres.Monedas.Where(m => m.CodigoISO3 == "MXN" && m.Estatus == Activo).Select(m => m.IdMoneda).FirstOrDefaultAsync(ct)
            : await motor.Sql.Monedas.Where(m => m.CodigoISO3 == "MXN" && m.Estatus == Activo).Select(m => m.IdMoneda).FirstOrDefaultAsync(ct);
        if (moneda == 0)
            return [];

        var tarifas = new Dictionary<int, Oferta?>();
        var elegidos = new List<Oferta[]>();
        foreach (var franja in alternativas.GroupBy(t => HoraLocal(t[0].Salida, aeropuerto.Zona).Hour / 8))
        {
            foreach (var tramos in franja.OrderBy(t => t[^1].Llegada - t[0].Salida).ThenBy(t => t.Length))
            {
                var disponibles = new List<Oferta>(tramos.Length);
                foreach (var candidata in tramos)
                {
                    if (!tarifas.TryGetValue(candidata.Vuelo, out var tramo))
                    {
                        tramo = await ResolverPorVuelo(candidata.Vuelo, moneda, ct);
                        tarifas[candidata.Vuelo] = tramo;
                    }
                    if (tramo is null || tramo.Disponibles < cantidad)
                        break;
                    disponibles.Add(tramo);
                }
                if (disponibles.Count != tramos.Length)
                    continue;
                elegidos.Add([.. disponibles]);
                break;
            }
        }
        await AnexarEscalas(elegidos.SelectMany(t => t).DistinctBy(t => t.Vuelo).ToArray(), ct);
        return elegidos.Select(Combinar).ToArray();

        void Continuar(Oferta vuelo)
        {
            if (camino.Count + 1 + distancias.GetValueOrDefault(vuelo.Destino, MaxTramos) > MaxTramos)
                return;

            camino.Add(vuelo);
            visitados.Add(vuelo.Destino);
            if (vuelo.Destino == destino)
                alternativas.Add([.. camino]);
            else
            {
                foreach (var siguiente in salidas[vuelo.Destino])
                {
                    if (!visitados.Contains(siguiente.Destino) && EsConexion(vuelo, siguiente))
                        Continuar(siguiente);
                }
            }
            camino.RemoveAt(camino.Count - 1);
            visitados.Remove(vuelo.Destino);
        }
    }

    private static bool EsConexion(Oferta anterior, Oferta siguiente)
    {
        var espera = siguiente.Salida - anterior.Llegada;
        return anterior.Destino == siguiente.Origen && anterior.MonedaId == siguiente.MonedaId &&
            espera >= EscalaMinima && espera <= EscalaMaxima;
    }

    private static Oferta Combinar(Oferta[] tramos)
    {
        var primero = tramos[0];
        var ultimo = tramos[^1];
        var mismaAerolinea = tramos.All(t => t.IdAerolinea == primero.IdAerolinea);
        var escalas = new List<EscalaDelVuelo>();
        foreach (var tramo in tramos)
        {
            if (tramo != primero)
                escalas.Add(new(tramo.Vuelo, tramo.OrigenIata));
            escalas.AddRange(tramo.Escalas);
        }

        return new Oferta
        {
            Origen = primero.Origen, OrigenIata = primero.OrigenIata, ZonaOrigen = primero.ZonaOrigen,
            Destino = ultimo.Destino, DestinoIata = ultimo.DestinoIata, ZonaDestino = ultimo.ZonaDestino,
            Salida = primero.Salida, Llegada = ultimo.Llegada,
            MonedaId = primero.MonedaId, Moneda = primero.Moneda, Precio = tramos.Sum(t => t.Precio),
            IdAerolinea = mismaAerolinea ? primero.IdAerolinea : null,
            Aerolinea = string.Join(" / ", tramos.Select(t => t.Aerolinea).Distinct()),
            Numero = string.Join(" / ", tramos.Select(t => t.Numero)),
            TarifaNombre = string.Join(" / ", tramos.Select(t => t.TarifaNombre).Distinct()),
            Disponibles = tramos.Min(t => t.Disponibles), Escalas = [.. escalas], Conexiones = tramos
        };
    }
}
