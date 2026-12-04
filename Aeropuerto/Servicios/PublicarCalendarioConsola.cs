using System.Data.Common;
using Microsoft.EntityFrameworkCore;

namespace Aeropuerto.Servicios;

internal static class PublicarCalendarioConsola
{
    public static async Task<int> Ejecutar(IServiceProvider servicios, string proveedor, string comando)
    {
        if (!MotorDeDatos.Valido(proveedor))
        {
            Console.Error.WriteLine("Indica el motor: SqlServer o PostgreSql.");
            return 1;
        }

        await using var scope = servicios.CreateAsyncScope();
        var motor = scope.ServiceProvider.GetRequiredService<MotorDeDatos>();
        motor.ElegirEnConsola(proveedor);
        try
        {
            var publicador = scope.ServiceProvider.GetRequiredService<PublicadorDeVuelos>();
            var resultado = comando switch
            {
                "--preparar-calendario-realista" => await publicador.PrepararRealista(CancellationToken.None),
                "--publicar-aerolineas" => await publicador.PublicarAerolineas(preparar: true, CancellationToken.None),
                _ => await publicador.PublicarComoSistema(CancellationToken.None)
            };
            if (resultado is null)
            {
                Console.Error.WriteLine("Falta un usuario activo de auditoría. Publica desde el panel de administración.");
                return 1;
            }

            Console.WriteLine($"{proveedor} | {resultado.Vuelos} vuelos nuevos | {resultado.Tarifas} tarifas nuevas | " +
                $"{resultado.Escalas} escalas nuevas | {resultado.DiasCubiertos}/365 días con vuelos | {resultado.RutasDiarias} rutas diarias de ida y vuelta.");
            return resultado.DiasCubiertos == CalendarioDeVuelos.Dias ? 0 : 2;
        }
        catch (Exception ex) when (ex is DbException or DbUpdateException or InvalidOperationException)
        {
            Console.Error.WriteLine(ex.GetBaseException().Message);
            return 1;
        }
    }
}
