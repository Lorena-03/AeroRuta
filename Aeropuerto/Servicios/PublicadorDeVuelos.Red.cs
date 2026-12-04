namespace Aeropuerto.Servicios;

public sealed partial class PublicadorDeVuelos
{
    private const string PrefijoRed = "ARN";

    private static readonly (string Origen, string Destino)[] Enlaces =
    [
        ("MTY", "JFK"), ("MTY", "BCN"), ("MTY", "MAN"), ("MTY", "YVR"), ("MTY", "NRT"),
        ("JFK", "LAX"), ("BCN", "MAD"), ("MAN", "LHR"), ("YVR", "YYZ"), ("NRT", "HND"),
        ("MTY", "GDL"), ("MTY", "MEX"), ("MTY", "CUN")
    ];

    private static void PublicarRed(Plantilla[] plantillas, AeropuertoBase[] aeropuertos, Horario[] guardados,
        DateOnly hoy, DateOnly fin, DateTime ahora, int moneda,
        Dictionary<int, List<(DateTime Salida, DateTime Llegada)>> agenda,
        HashSet<(int Aerolinea, int Origen, int Destino, DateTime Salida)> horarios,
        List<VueloPublicado> nuevos, HashSet<DateOnly> fechasConVuelo)
    {
        var referencias = plantillas.Where(p => p.Directo && p.Tarifas.Any(t => t.Moneda == moneda)).ToArray();
        if (referencias.Length == 0)
            return;

        var codigos = aeropuertos.ToDictionary(a => a.Codigo, a => a.Id, StringComparer.OrdinalIgnoreCase);
        var bases = plantillas.OrderByDescending(p => p.Directo).ThenBy(p => p.Id).ToLookup(p => (p.Origen, p.Destino));
        var aviones = plantillas.Select(p => p.Avion).Distinct().Order().ToArray();
        var publicados = guardados.Where(v => v.Codigo.StartsWith(PrefijoRed, StringComparison.Ordinal))
            .Select(v => (v.Codigo, FechaLocal(v.Salida, v.Zona))).ToHashSet();
        var frecuencias = guardados.Where(v => v.Disponible && v.Codigo.StartsWith(PrefijoRed, StringComparison.Ordinal) && v.Codigo.Length >= 10)
            .Select(v => Franja(v.Codigo, CompraDeVuelos.HoraLocal(v.Salida, v.Zona))).ToHashSet();
        foreach (var avion in aviones)
            agenda.TryAdd(avion, []);

        var enlaces = new List<(TramoDiario Ida, TramoDiario Regreso, TimeZoneInfo Zona)>();
        foreach (var (origen, destino) in Enlaces)
        {
            if (!codigos.TryGetValue(origen, out var idOrigen) || !codigos.TryGetValue(destino, out var idDestino))
                continue;
            if (bases[(idOrigen, idDestino)].FirstOrDefault() is not { } ida ||
                bases[(idDestino, idOrigen)].FirstOrDefault() is not { } vuelta)
                continue;
            enlaces.Add((CrearTramo(ida, origen + destino), CrearTramo(vuelta, destino + origen), CompraDeVuelos.Zona(ida.Zona)));
        }

        for (var fecha = hoy.AddDays(-1); fecha <= fin.AddDays(3); fecha = fecha.AddDays(1))
        {
            for (var turno = 0; turno < 3; turno++)
            {
                for (var i = 0; i < enlaces.Count; i++)
                {
                    var (ida, vuelta, zona) = enlaces[i];
                    var codigoIda = ida.Codigo + turno;
                    if (publicados.Contains((codigoIda, fecha)))
                        continue;

                    var inicio = fecha.ToDateTime(new TimeOnly(2 + 8 * turno, (i * 7 + (int)fecha.DayOfWeek * 5) % 45));
                    var rotacion = ida.Duracion + Margen + vuelta.Duracion;
                    for (var retraso = 0; retraso <= 105; retraso += 15)
                    {
                        var local = inicio.AddMinutes(retraso);
                        if (zona.IsInvalidTime(local))
                            continue;
                        var salida = DateTime.SpecifyKind(TimeZoneInfo.ConvertTimeToUtc(local, zona), DateTimeKind.Unspecified);
                        if (salida <= ahora)
                            continue;

                        var regreso = salida + ida.Duracion + Margen;
                        var regresoLocal = CompraDeVuelos.HoraLocal(regreso, vuelta.Base.Zona);
                        var codigoVuelta = vuelta.Codigo + turno;
                        var fechaVuelta = DateOnly.FromDateTime(regresoLocal);
                        if (publicados.Contains((codigoVuelta, fechaVuelta)))
                            continue;
                        var horarioIda = (ida.Base.Aerolinea, ida.Base.Origen, ida.Base.Destino, salida);
                        var horarioVuelta = (vuelta.Base.Aerolinea, vuelta.Base.Origen, vuelta.Base.Destino, regreso);
                        if (horarios.Contains(horarioIda) || horarios.Contains(horarioVuelta))
                            continue;

                        var finRotacion = salida + rotacion;
                        var avion = aviones.FirstOrDefault(id => !agenda[id].Any(v =>
                            v.Salida < finRotacion + Margen && v.Llegada + Margen > salida));
                        if (avion == 0)
                            continue;

                        agenda[avion].Add((salida, finRotacion));
                        horarios.Add(horarioIda);
                        horarios.Add(horarioVuelta);
                        publicados.Add((codigoIda, fecha));
                        publicados.Add((codigoVuelta, fechaVuelta));
                        fechasConVuelo.Add(fecha);
                        fechasConVuelo.Add(fechaVuelta);
                        Guardar(ida, codigoIda, avion, salida, local, turno);
                        Guardar(vuelta, codigoVuelta, avion, regreso, regresoLocal, turno);
                        break;
                    }
                }
            }
        }

        var tramos = enlaces.SelectMany(e => new[] { e.Ida, e.Regreso }).OrderByDescending(t => t.Duracion).ToArray();
        for (var fecha = hoy; fecha <= fin.AddDays(3); fecha = fecha.AddDays(1))
        {
            foreach (var tramo in tramos)
            {
                var zona = CompraDeVuelos.Zona(tramo.Base.Zona);
                for (var turno = 0; turno < 3; turno++)
                {
                    var codigo = tramo.Codigo + "C" + turno;
                    if (frecuencias.Contains((tramo.Codigo, fecha, turno)) || publicados.Contains((codigo, fecha)))
                        continue;

                    for (var minuto = 0; minuto < 480; minuto += 30)
                    {
                        var hora = new TimeOnly(8 * turno, 0).AddMinutes((minuto + 150 + (int)fecha.DayOfWeek * 30) % 480);
                        var local = fecha.ToDateTime(hora);
                        if (zona.IsInvalidTime(local))
                            continue;
                        var salida = DateTime.SpecifyKind(TimeZoneInfo.ConvertTimeToUtc(local, zona), DateTimeKind.Unspecified);
                        var marca = (tramo.Base.Aerolinea, tramo.Base.Origen, tramo.Base.Destino, salida);
                        if (salida <= ahora || horarios.Contains(marca))
                            continue;

                        var llegada = salida + tramo.Duracion;
                        var avion = aviones.FirstOrDefault(id => !agenda[id].Any(v =>
                            v.Salida < llegada + Margen && v.Llegada + Margen > salida));
                        if (avion == 0)
                            continue;

                        agenda[avion].Add((salida, llegada));
                        horarios.Add(marca);
                        fechasConVuelo.Add(fecha);
                        Guardar(tramo, codigo, avion, salida, local, turno);
                        break;
                    }
                }
            }
        }

        TramoDiario CrearTramo(Plantilla baseVuelo, string ruta)
        {
            var duracion = baseVuelo.Llegada - baseVuelo.Salida;
            var referencia = baseVuelo.Tarifas.Any(t => t.Moneda == moneda) ? baseVuelo :
                referencias.MinBy(p => ((p.Llegada - p.Salida) - duracion).Duration())!;
            return new TramoDiario(PrefijoRed + ruta, baseVuelo, duracion,
                referencia.Tarifas.Where(t => t.Moneda == moneda).ToArray());
        }

        void Guardar(TramoDiario tramo, string codigo, int avion, DateTime salida, DateTime local, int turno)
        {
            frecuencias.Add(Franja(codigo, local));
            var tarifas = PrepararTarifas(tramo.Tarifas, local, 0.94m + turno * 0.07m);
            nuevos.Add(new VueloPublicado(codigo, tramo.Base.Aerolinea, tramo.Base.Origen, tramo.Base.Destino,
                avion, salida, salida + tramo.Duracion, tarifas));
        }
    }

    private static (string Codigo, DateOnly Fecha, int Turno) Franja(string codigo, DateTime local) =>
        (codigo[..9], DateOnly.FromDateTime(local), local.Hour / 8);
}
