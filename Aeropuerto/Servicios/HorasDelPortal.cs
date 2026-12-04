using System.Globalization;

namespace Aeropuerto.Servicios;

internal static class HorasDelPortal
{
    internal const string General = "America/Mexico_City";

    internal static DateTimeOffset Local(DateTime instante, string zona) =>
        TimeZoneInfo.ConvertTime(new DateTimeOffset(DateTime.SpecifyKind(instante, DateTimeKind.Utc)),
            CompraDeVuelos.Zona(zona));

    internal static string Nombre(string zona) =>
        TimeZoneInfo.TryFindSystemTimeZoneById(zona, out _) ? zona : "UTC";

    internal static string Mostrar(DateTime instante, string zona)
    {
        var local = Local(instante, zona);
        return $"{local.ToString("dd/MM/yyyy HH:mm:ss.FFFFFFF", CultureInfo.InvariantCulture)} · {Nombre(zona)} (UTC{local:zzz})";
    }
}
