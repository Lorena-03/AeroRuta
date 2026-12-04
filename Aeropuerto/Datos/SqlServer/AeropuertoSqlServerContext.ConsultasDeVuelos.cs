using System.Data.Common;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Diagnostics;

namespace Aeropuerto.Datos.SqlServer;

public partial class AeropuertoSqlServerContext
{
    internal const string ConsultaDeVuelos = "AeroRuta: consulta acotada de vuelos";

    protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder) =>
        optionsBuilder.AddInterceptors(LimitarMemoriaDeConsulta.Instancia);

    private sealed class LimitarMemoriaDeConsulta : DbCommandInterceptor
    {
        internal static readonly LimitarMemoriaDeConsulta Instancia = new();

        public override ValueTask<InterceptionResult<DbDataReader>> ReaderExecutingAsync(DbCommand command,
            CommandEventData eventData, InterceptionResult<DbDataReader> result, CancellationToken cancellationToken = default)
        {
            if (command.CommandText.StartsWith("-- " + ConsultaDeVuelos, StringComparison.Ordinal))
                command.CommandText = command.CommandText.TrimEnd().TrimEnd(';') + "\nOPTION (MAXDOP 1, MAX_GRANT_PERCENT = 0.1);";
            return ValueTask.FromResult(result);
        }
    }
}
