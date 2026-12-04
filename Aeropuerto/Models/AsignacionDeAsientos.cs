namespace Aeropuerto.Models;

public static class AsignacionDeAsientos
{
    private static decimal Factor(string clase) => clase.Trim().ToUpperInvariant() switch
    {
        "EJECUTIVA" or "NEGOCIOS" or "BUSINESS" or "PRIMERA" => 0.30m,
        "PREMIUM" => 0.18m,
        _ => 0.08m
    };

    public static decimal Suplemento(decimal tarifa, AsientoDeCabina asiento) =>
        decimal.Round(tarifa * Factor(asiento.Clase), 2, MidpointRounding.AwayFromZero);

    public static AsientoDeCabina[]? Asignar(AsientoDeCabina[] cabina, int[] elecciones)
    {
        var disponibles = cabina.Where(a => !a.Ocupado).ToDictionary(a => a.Id);
        if (disponibles.Count < elecciones.Length)
            return null;

        var asignados = new AsientoDeCabina[elecciones.Length];
        for (var i = 0; i < elecciones.Length; i++)
        {
            if (elecciones[i] == 0)
                continue;
            if (!disponibles.Remove(elecciones[i], out var elegido))
                return null;
            asignados[i] = elegido;
        }

        var automaticos = new Queue<AsientoDeCabina>(disponibles.Values.OrderBy(a => Factor(a.Clase))
            .ThenBy(a => a.Fila).ThenBy(a => a.Columna, StringComparer.Ordinal).ThenBy(a => a.Id));
        for (var i = 0; i < asignados.Length; i++)
            asignados[i] ??= automaticos.Dequeue();

        return asignados;
    }
}
