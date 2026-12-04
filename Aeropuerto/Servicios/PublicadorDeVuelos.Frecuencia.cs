namespace Aeropuerto.Servicios;

public sealed partial class PublicadorDeVuelos
{
    private const string PrefijoDirecto = "ARD";
    private const string PrefijoEscala = "ARE";
    private static readonly TimeSpan TiempoEnEscala = TimeSpan.FromHours(1);

    private static readonly (string Origen, string Destino, string Escala)[] Rutas =
    [
        ("MTY", "MEX", "GDL"),
        ("MEX", "GDL", "MTY"),
        ("MEX", "CUN", "GDL"),
        ("MTY", "GDL", "MEX"),
        ("MTY", "CUN", "MEX"),
        ("GDL", "CUN", "MEX")
    ];

    private sealed record TramoDiario(string Codigo, Plantilla Base, TimeSpan Duracion, TarifaBase[] Tarifas,
        string? Escala = null, TimeSpan HastaEscala = default);

    private static int PublicarFrecuencias(Plantilla[] plantillas, AeropuertoBase[] aeropuertos, Horario[] guardados,
        DateOnly hoy, DateOnly fin, Dictionary<int, List<(DateTime Salida, DateTime Llegada)>> agenda,
        HashSet<(int Aerolinea, int Origen, int Destino, DateTime Salida)> horarios,
        List<VueloPublicado> nuevos, HashSet<DateOnly> fechasConVuelo)
    {
        var ids = aeropuertos.ToDictionary(a => a.Codigo, a => a.Id, StringComparer.OrdinalIgnoreCase);
        var bases = plantillas.Where(p => p.Directo).OrderBy(p => p.Id).ToLookup(p => (p.Origen, p.Destino));
        var aviones = plantillas.Select(p => p.Avion).Distinct().Order().ToArray();
        foreach (var avion in aviones)
            agenda.TryAdd(avion, []);

        var publicados = guardados.Where(v => v.Codigo.StartsWith(PrefijoDirecto, StringComparison.Ordinal) ||
                v.Codigo.StartsWith(PrefijoEscala, StringComparison.Ordinal))
            .ToLookup(v => (v.Codigo, FechaLocal(v.Salida, v.Zona)));
        var rutasCompletas = 0;
        for (var i = 0; i < Rutas.Length; i++)
        {
            var ruta = Rutas[i];
            if (!ids.TryGetValue(ruta.Origen, out var origen) || !ids.TryGetValue(ruta.Destino, out var destino) ||
                !ids.TryGetValue(ruta.Escala, out var escala))
                continue;

            var pares = from ida in bases[(origen, destino)]
                        from vuelta in bases[(destino, origen)]
                        let monedas = ida.Tarifas.Select(t => t.Moneda).Intersect(vuelta.Tarifas.Select(t => t.Moneda)).ToHashSet()
                        where monedas.Count > 0
                        select (Ida: ida, Vuelta: vuelta, Monedas: monedas);
            var (baseIda, baseVuelta, moneda) = pares.FirstOrDefault();
            if (baseIda is null || baseVuelta is null)
                continue;

            var idaDirecta = new TramoDiario(PrefijoDirecto + ruta.Origen + ruta.Destino, baseIda,
                baseIda.Llegada - baseIda.Salida, baseIda.Tarifas.Where(t => moneda.Contains(t.Moneda)).ToArray());
            var vueltaDirecta = new TramoDiario(PrefijoDirecto + ruta.Destino + ruta.Origen, baseVuelta,
                baseVuelta.Llegada - baseVuelta.Salida, baseVuelta.Tarifas.Where(t => moneda.Contains(t.Moneda)).ToArray());
            var idaConEscala = ConEscala(idaDirecta, bases[(origen, escala)].FirstOrDefault(),
                bases[(escala, destino)].FirstOrDefault(), ruta.Escala, ruta.Origen + ruta.Destino);
            var vueltaConEscala = ConEscala(vueltaDirecta, bases[(destino, escala)].FirstOrDefault(),
                bases[(escala, origen)].FirstOrDefault(), ruta.Escala, ruta.Destino + ruta.Origen);
            var completa = true;

            for (var fecha = hoy.AddDays(1); fecha <= fin; fecha = fecha.AddDays(1))
            {
                var minuto = (i * 25 + (int)fecha.DayOfWeek * 20) % 150;
                var directo = PublicarRotacion(idaDirecta, vueltaDirecta, fecha, new TimeOnly(6, 0).AddMinutes(minuto));
                var conEscala = idaConEscala is not null && vueltaConEscala is not null &&
                    PublicarRotacion(idaConEscala, vueltaConEscala, fecha, new TimeOnly(11, 0).AddMinutes(minuto));
                completa &= directo && conEscala;
            }
            if (completa)
                rutasCompletas++;
        }
        return rutasCompletas;

        bool PublicarRotacion(TramoDiario ida, TramoDiario vuelta, DateOnly fecha, TimeOnly inicio)
        {
            var idaGuardada = publicados[(ida.Codigo, fecha)];
            var vueltaGuardada = publicados[(vuelta.Codigo, fecha)];
            if (idaGuardada.Any() || vueltaGuardada.Any())
                return idaGuardada.Any(v => v.Disponible) && vueltaGuardada.Any(v => v.Disponible);

            var zonaIda = CompraDeVuelos.Zona(ida.Base.Zona);
            var zonaVuelta = CompraDeVuelos.Zona(vuelta.Base.Zona);
            var aeronaves = aviones.Prepend(ida.Base.Avion).Distinct();
            var duracionRotacion = ida.Duracion + Margen + vuelta.Duracion;
            for (var local = fecha.ToDateTime(inicio); DateOnly.FromDateTime(local) == fecha; local = local.AddMinutes(30))
            {
                if (zonaIda.IsInvalidTime(local))
                    continue;
                var salida = DateTime.SpecifyKind(TimeZoneInfo.ConvertTimeToUtc(local, zonaIda), DateTimeKind.Unspecified);
                var regreso = salida + ida.Duracion + Margen;
                var regresoLocal = CompraDeVuelos.HoraLocal(regreso, zonaVuelta.Id);
                if (DateOnly.FromDateTime(regresoLocal) != fecha)
                    continue;

                var horarioIda = (ida.Base.Aerolinea, ida.Base.Origen, ida.Base.Destino, salida);
                var horarioVuelta = (vuelta.Base.Aerolinea, vuelta.Base.Origen, vuelta.Base.Destino, regreso);
                if (horarios.Contains(horarioIda) || horarios.Contains(horarioVuelta))
                    continue;
                var avion = aeronaves.FirstOrDefault(a => !agenda[a].Any(v =>
                    v.Salida < salida + duracionRotacion + Margen && v.Llegada + Margen > salida));
                if (avion == 0)
                    continue;

                agenda[avion].Add((salida, salida + duracionRotacion));
                horarios.Add(horarioIda);
                horarios.Add(horarioVuelta);
                nuevos.Add(PrepararVuelo(ida, avion, salida, local));
                nuevos.Add(PrepararVuelo(vuelta, avion, regreso, regresoLocal));
                fechasConVuelo.Add(fecha);
                return true;
            }
            return false;
        }
    }

    private static TramoDiario? ConEscala(TramoDiario directo, Plantilla? primero, Plantilla? segundo, string lugar, string ruta)
    {
        if (primero is null || segundo is null)
            return null;
        var hastaEscala = primero.Llegada - primero.Salida;
        return directo with
        {
            Codigo = PrefijoEscala + ruta,
            Duracion = hastaEscala + TiempoEnEscala + (segundo.Llegada - segundo.Salida),
            Escala = lugar,
            HastaEscala = hastaEscala
        };
    }

    private static VueloPublicado PrepararVuelo(TramoDiario tramo, int avion, DateTime salida, DateTime salidaLocal)
    {
        var llegadaEscala = salida + tramo.HastaEscala;
        var escala = tramo.Escala is null ? null : new EscalaPublicada(tramo.Escala, llegadaEscala, llegadaEscala + TiempoEnEscala);
        return new VueloPublicado(tramo.Codigo, tramo.Base.Aerolinea, tramo.Base.Origen, tramo.Base.Destino, avion,
            salida, salida + tramo.Duracion, PrepararTarifas(tramo.Tarifas, salidaLocal, escala is null ? 1m : 0.92m), escala);
    }
}
