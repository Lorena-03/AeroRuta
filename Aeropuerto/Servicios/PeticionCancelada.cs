using Microsoft.Data.SqlClient;

namespace Aeropuerto.Servicios;

internal sealed class PeticionCancelada(RequestDelegate siguiente)
{
    public async Task InvokeAsync(HttpContext contexto)
    {
        var cancelacion = contexto.RequestAborted;
        try
        {
            cancelacion.ThrowIfCancellationRequested();
            await siguiente(contexto);
        }
        catch (Exception ex) when (cancelacion.IsCancellationRequested &&
            ex is OperationCanceledException or SqlException)
        {
            // SqlClient puede devolver SqlException al cancelar un comando en curso.
            if (!contexto.Response.HasStarted)
                contexto.Response.StatusCode = StatusCodes.Status499ClientClosedRequest;
        }
    }
}
