using Aeropuerto.Datos.PostgreSql;
using Aeropuerto.Datos.SqlServer;
using Microsoft.EntityFrameworkCore;

namespace Aeropuerto.Servicios;

public sealed class MotorDeDatos(
    AeropuertoSqlServerContext sql,
    AeropuertoPostgreSqlContext postgres,
    IHttpContextAccessor accessor)
{
    public const string SqlServer = "SqlServer";
    public const string PostgreSql = "PostgreSql";
    public const string Cookie = "Aeropuerto.Motor";
    public const bool Activo = true;
    public const bool Inactivo = false;

    private string? motorConsola;
    public string Actual => motorConsola ?? (accessor.HttpContext?.Request.Cookies[Cookie] == PostgreSql ? PostgreSql : SqlServer);

    internal void ElegirEnConsola(string nombre)
    {
        if (accessor.HttpContext is not null || !Valido(nombre))
            throw new InvalidOperationException("Motor de consola inválido.");
        motorConsola = nombre;
    }
    public string Etiqueta => Actual == PostgreSql ? "PostgreSQL" : "SQL Server";
    public bool UsaPostgreSql => Actual == PostgreSql;
    public DbContext Base => UsaPostgreSql ? postgres : sql;
    public AeropuertoSqlServerContext Sql => sql;
    public AeropuertoPostgreSqlContext Postgres => postgres;

    public static DateTime Ahora => DateTime.SpecifyKind(DateTime.UtcNow, DateTimeKind.Unspecified);

    public static bool Valido(string? nombre) => nombre is SqlServer or PostgreSql;
    public DbContext Para(string nombre) => nombre == PostgreSql ? postgres : sql;

    internal Task ConfigurarAuditoria(int usuario, CancellationToken ct) => UsaPostgreSql
        ? Postgres.Database.ExecuteSqlInterpolatedAsync($"SELECT set_config('aeropuerto.usuario_id', CAST({usuario} AS text), true);", ct)
        : Task.CompletedTask;
}

