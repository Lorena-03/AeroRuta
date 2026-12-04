using System.Data.Common;
using Microsoft.EntityFrameworkCore;

namespace Aeropuerto.Servicios;

internal sealed class RenovacionDelCalendario(IServiceScopeFactory scopes, IConfiguration config,
    ILogger<RenovacionDelCalendario> logger) : BackgroundService
{
    protected override async Task ExecuteAsync(CancellationToken ct)
    {
        string[] proveedores = [MotorDeDatos.SqlServer, MotorDeDatos.PostgreSql];
        var revisados = new HashSet<string>();
        DateOnly? fechaRevisada = null;
        while (!ct.IsCancellationRequested)
        {
            var hoy = CalendarioDeVuelos.Hoy;
            if (hoy != fechaRevisada)
            {
                fechaRevisada = hoy;
                revisados.Clear();
            }

            var siguiente = CalendarioDeVuelos.InicioUtc(hoy.AddDays(1), "America/Mexico_City");
            var reintentar = false;
            foreach (var proveedor in proveedores)
            {
                if (revisados.Contains(proveedor) || string.IsNullOrWhiteSpace(config.GetConnectionString("Aeropuerto" + proveedor)))
                    continue;
                if (await Renovar(proveedor, ct))
                    revisados.Add(proveedor);
                else
                    reintentar = true;
            }

            var espera = siguiente - MotorDeDatos.Ahora;
            if (reintentar && espera > TimeSpan.FromMinutes(5))
                espera = TimeSpan.FromMinutes(5);
            if (espera > TimeSpan.Zero)
                await Task.Delay(espera, ct);
        }
    }

    private async Task<bool> Renovar(string proveedor, CancellationToken ct)
    {
        try
        {
            await using var scope = scopes.CreateAsyncScope();
            scope.ServiceProvider.GetRequiredService<MotorDeDatos>().ElegirEnConsola(proveedor);
            var publicador = scope.ServiceProvider.GetRequiredService<PublicadorDeVuelos>();
            var resultado = await publicador.PublicarComoSistema(ct);
            if (resultado is null)
                logger.LogWarning("Falta un usuario de auditoría activo para renovar el calendario de {Proveedor}.", proveedor);
            else
                logger.LogInformation("Calendario de {Proveedor}: {Vuelos} vuelos nuevos, {Dias} días con vuelos y {Rutas} rutas diarias.",
                    proveedor, resultado.Vuelos, resultado.DiasCubiertos, resultado.RutasDiarias);
            await publicador.PublicarAerolineas(preparar: false, ct);
            return true;
        }
        catch (Exception ex) when (ex is DbException or DbUpdateException or InvalidOperationException)
        {
            logger.LogWarning("No se pudo renovar el calendario de {Proveedor}. Tipo {Tipo}", proveedor, ex.GetBaseException().GetType().Name);
            return false;
        }
    }
}
