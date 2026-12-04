namespace Aeropuerto.Servicios;

public static class CalendarioDeVuelos
{
    public const int Dias = 365;
    public static DateOnly Hoy => DateOnly.FromDateTime(CompraDeVuelos.HoraLocal(DateTime.UtcNow, "America/Mexico_City"));
    public static DateOnly UltimaFecha(DateOnly hoy) => hoy.AddDays(Dias);

    public static bool Incluye(DateTime instante, DateOnly hoy) => Incluye(instante, hoy, UltimaFecha(hoy));

    internal static bool Incluye(DateTime instante, DateOnly desde, DateOnly hasta)
    {
        var fecha = DateOnly.FromDateTime(instante);
        return fecha >= desde && fecha <= hasta;
    }

    internal static DateTime InicioUtc(DateOnly fecha, string zona)
    {
        var local = CompraDeVuelos.Zona(zona);
        var inicio = fecha.ToDateTime(TimeOnly.MinValue);
        while (local.IsInvalidTime(inicio))
            inicio = inicio.AddMinutes(1);

        var utc = local.IsAmbiguousTime(inicio)
            ? new DateTimeOffset(inicio, local.GetAmbiguousTimeOffsets(inicio).Max()).UtcDateTime
            : TimeZoneInfo.ConvertTimeToUtc(inicio, local);
        return DateTime.SpecifyKind(utc, DateTimeKind.Unspecified);
    }
}
