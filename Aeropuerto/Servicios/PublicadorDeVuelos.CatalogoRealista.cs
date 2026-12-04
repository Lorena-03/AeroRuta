using System.Data;
using System.Text.Json;
using Aeropuerto.Models;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Storage;
using Postgre = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Servicios;

public sealed partial class PublicadorDeVuelos
{
    private static readonly Dictionary<string, string> NombresDeAeropuertos = new(StringComparer.OrdinalIgnoreCase)
    {
        ["MEX"] = "Aeropuerto Internacional Benito Juárez",
        ["MTY"] = "Aeropuerto Internacional de Monterrey",
        ["GDL"] = "Aeropuerto Internacional de Guadalajara",
        ["CUN"] = "Aeropuerto Internacional de Cancún",
        ["LAX"] = "Aeropuerto Internacional de Los Ángeles",
        ["JFK"] = "Aeropuerto Internacional John F. Kennedy",
        ["YYZ"] = "Aeropuerto Internacional Toronto Pearson",
        ["YVR"] = "Aeropuerto Internacional de Vancouver",
        ["MAD"] = "Aeropuerto Adolfo Suárez Madrid-Barajas",
        ["BCN"] = "Aeropuerto Josep Tarradellas Barcelona-El Prat",
        ["LHR"] = "Aeropuerto de Londres-Heathrow",
        ["MAN"] = "Aeropuerto de Manchester",
        ["HND"] = "Aeropuerto Internacional de Tokio-Haneda",
        ["NRT"] = "Aeropuerto Internacional de Narita"
    };
    private sealed record AsientoRealista(string Numero, int Tipo, int Clase);

    private async Task<int> CrearOperadorRealista(int usuario, CancellationToken ct)
    {
        if (motor.UsaPostgreSql)
        {
            var operador = new Postgre.Aerolineas
            {
                CodigoIATA = "ZY", CodigoICAO = CodigoOperadorRealista, Nombre = NombreOperadorRealista, Estatus = Activo, CreadoPor = usuario
            };
            motor.Postgres.Add(operador);
            await motor.Postgres.SaveChangesAsync(ct);
            return operador.IdAerolinea;
        }
        else
        {
            var operador = new Sql.Aerolineas
            {
                CodigoIATA = "ZY", CodigoICAO = CodigoOperadorRealista, Nombre = NombreOperadorRealista, Estatus = Activo, CreadoPor = usuario
            };
            motor.Sql.Add(operador);
            await motor.Sql.SaveChangesAsync(ct);
            return operador.IdAerolinea;
        }
    }

    private async Task<Dictionary<string, AeropuertoDeViaje>> CatalogoDeAeropuertos(bool preparar, int usuario, DateTime ahora, CancellationToken ct)
    {
        if (motor.UsaPostgreSql)
        {
            var aeropuertos = await motor.Postgres.Aeropuertos.Where(a => a.Estatus == Activo).ToArrayAsync(ct);
            foreach (var a in aeropuertos.Where(a => preparar && a.Nombre.Contains("escenario", StringComparison.OrdinalIgnoreCase)))
            {
                if (!NombresDeAeropuertos.TryGetValue(a.CodigoIATA.Trim(), out var nombre))
                    continue;
                a.Nombre = nombre;
                a.ModificadoPor = usuario;
                a.FechaModificacion = ahora;
            }
            if (preparar)
                await motor.Postgres.SaveChangesAsync(ct);
            return aeropuertos.ToDictionary(a => a.CodigoIATA.Trim(), a => new AeropuertoDeViaje(a.IdAeropuerto, a.Nombre, a.CodigoIATA.Trim(), a.ZonaHoraria));
        }
        else
        {
            var aeropuertos = await motor.Sql.Aeropuertos.Where(a => a.Estatus == Activo).ToArrayAsync(ct);
            foreach (var a in aeropuertos.Where(a => preparar && a.Nombre.Contains("escenario", StringComparison.OrdinalIgnoreCase)))
            {
                if (!NombresDeAeropuertos.TryGetValue(a.CodigoIATA.Trim(), out var nombre))
                    continue;
                a.Nombre = nombre;
                a.ModificadoPor = usuario;
                a.FechaModificacion = ahora;
            }
            if (preparar)
                await motor.Sql.SaveChangesAsync(ct);
            return aeropuertos.ToDictionary(a => a.CodigoIATA.Trim(), a => new AeropuertoDeViaje(a.IdAeropuerto, a.Nombre, a.CodigoIATA.Trim(), a.ZonaHoraria));
        }
    }

    private Task<int> AvionRealista(RutaRealista ruta, int unidad, bool largo, bool preparar, int usuario, CancellationToken ct) =>
        AvionProgramado($"ARX-{ruta.Origen}{ruta.Destino}-{unidad}", largo, preparar, usuario, ct);

    private async Task<int> AvionProgramado(string matricula, bool largo, bool preparar, int usuario, CancellationToken ct)
    {
        var modelo = largo ? "Boeing 787-9" : "Airbus A320neo";
        const string descripcion = "Configuración de cabina de AeroRuta para su calendario programado.";

        if (motor.UsaPostgreSql)
        {
            var db = motor.Postgres;
            var actual = await db.Aviones.SingleOrDefaultAsync(a => a.Matricula == matricula, ct);
            if (actual is not null)
                return ValidarAvionRealista(actual.IdAvion, actual.Estatus, actual.Descripcion, matricula, descripcion);
            if (!preparar)
                throw new InvalidOperationException($"Falta el avión programado {matricula}.");

            var asientos = await ConfigurarCabina(largo, usuario, ct);
            var avion = new Postgre.Aviones
            {
                Matricula = matricula, Modelo = modelo, CapacidadPasajeros = asientos.Length, Descripcion = descripcion, CreadoPor = usuario, Estatus = Activo
            };
            db.Add(avion);
            await db.SaveChangesAsync(ct);
            await InsertarCabina(avion.IdAvion, asientos, usuario, ct);
            return avion.IdAvion;
        }
        else
        {
            var db = motor.Sql;
            var actual = await db.Aviones.SingleOrDefaultAsync(a => a.Matricula == matricula, ct);
            if (actual is not null)
                return ValidarAvionRealista(actual.IdAvion, actual.Estatus, actual.Descripcion, matricula, descripcion);
            if (!preparar)
                throw new InvalidOperationException($"Falta el avión programado {matricula}.");

            var asientos = await ConfigurarCabina(largo, usuario, ct);
            var avion = new Sql.Aviones
            {
                Matricula = matricula, Modelo = modelo, CapacidadPasajeros = asientos.Length, Descripcion = descripcion, CreadoPor = usuario, Estatus = Activo
            };
            db.Add(avion);
            await db.SaveChangesAsync(ct);
            await InsertarCabina(avion.IdAvion, asientos, usuario, ct);
            return avion.IdAvion;
        }
    }

    private async Task InsertarCabina(int avion, AsientoRealista[] asientos, int usuario, CancellationToken ct)
    {
        var db = motor.Base;
        await using var comando = db.Database.GetDbConnection().CreateCommand();
        comando.Transaction = db.Database.CurrentTransaction!.GetDbTransaction();
        comando.CommandTimeout = 120;
        comando.CommandText = motor.UsaPostgreSql ? """
            INSERT INTO dbo."Asientos" ("IdAvion", "IdTipoAsiento", "IdClaseVuelo", "Numero", "CreadoPor", "Estatus")
            SELECT @avion, a."Tipo", a."Clase", a."Numero", @usuario, TRUE
            FROM jsonb_to_recordset(CAST(@cabina AS jsonb)) AS a("Numero" text, "Tipo" integer, "Clase" integer);
            """ : """
            INSERT dbo.Asientos (IdAvion, IdTipoAsiento, IdClaseVuelo, Numero, CreadoPor, Estatus)
            SELECT @avion, a.Tipo, a.Clase, a.Numero, @usuario, 1
            FROM OPENJSON(@cabina) WITH (Numero varchar(10), Tipo int, Clase int) a
            OPTION (MAXDOP 1, MAX_GRANT_PERCENT = 0.1);
            """;
        AgregarParametro("@avion", DbType.Int32, avion);
        AgregarParametro("@usuario", DbType.Int32, usuario);
        AgregarParametro("@cabina", DbType.String, JsonSerializer.Serialize(asientos));
        await comando.ExecuteNonQueryAsync(ct);

        void AgregarParametro(string nombre, DbType tipo, object valor)
        {
            var parametro = comando.CreateParameter();
            parametro.ParameterName = nombre;
            parametro.DbType = tipo;
            parametro.Value = valor;
            comando.Parameters.Add(parametro);
        }
    }

    private static int ValidarAvionRealista(int id, bool estatus, string? etiqueta, string matricula, string esperada) =>
        estatus == Activo && etiqueta == esperada ? id : throw new InvalidOperationException($"El avión programado {matricula} está ocupado o inactivo.");

    private async Task<AsientoRealista[]> ConfigurarCabina(bool largo, int usuario, CancellationToken ct)
    {
        var clases = motor.UsaPostgreSql
            ? await motor.Postgres.ClasesDeVuelos.Where(c => c.Estatus == Activo).Select(c => new { Id = c.IdClaseVuelo, c.Nombre }).ToArrayAsync(ct)
            : await motor.Sql.ClasesDeVuelos.Where(c => c.Estatus == Activo).Select(c => new { Id = c.IdClaseVuelo, c.Nombre }).ToArrayAsync(ct);
        var turista = clases.FirstOrDefault(c => c.Nombre.StartsWith("Tur", StringComparison.OrdinalIgnoreCase)
            || c.Nombre.StartsWith("Eco", StringComparison.OrdinalIgnoreCase))?.Id
            ?? throw new InvalidOperationException("Falta la clase de vuelo Turista o Económica.");
        var premium = clases.FirstOrDefault(c => c.Nombre.Equals("Premium", StringComparison.OrdinalIgnoreCase))?.Id
            ?? throw new InvalidOperationException("Falta la clase de vuelo Premium.");
        var ejecutiva = largo ? clases.FirstOrDefault(c => c.Nombre.StartsWith("Ejec", StringComparison.OrdinalIgnoreCase)
            || c.Nombre.StartsWith("Neg", StringComparison.OrdinalIgnoreCase) || c.Nombre.StartsWith("Business", StringComparison.OrdinalIgnoreCase))?.Id
            ?? throw new InvalidOperationException("Falta la clase de vuelo Ejecutiva.") : turista;
        var ventana = await TipoDeAsiento("Ventana", usuario, ct);
        var pasillo = await TipoDeAsiento("Pasillo", usuario, ct);
        var centro = await TipoDeAsiento("Centro", usuario, ct);
        var asientos = new List<AsientoRealista>();

        if (largo)
        {
            AgregarFilas(1, 6, ejecutiva, "ADGK", [ventana, pasillo, pasillo, ventana]);
            AgregarFilas(7, 10, premium, "ABCDEFGHK", [ventana, centro, pasillo, pasillo, centro, pasillo, pasillo, centro, ventana]);
            AgregarFilas(11, 34, turista, "ABCDEFGHK", [ventana, centro, pasillo, pasillo, centro, pasillo, pasillo, centro, ventana]);
        }
        else
        {
            AgregarFilas(1, 5, premium, "ABCDEF", [ventana, centro, pasillo, pasillo, centro, ventana]);
            AgregarFilas(6, 30, turista, "ABCDEF", [ventana, centro, pasillo, pasillo, centro, ventana]);
        }
        return asientos.ToArray();

        void AgregarFilas(int primera, int ultima, int clase, string letras, int[] posiciones)
        {
            for (var fila = primera; fila <= ultima; fila++)
                for (var columna = 0; columna < letras.Length; columna++)
                    asientos.Add(new AsientoRealista(FormattableString.Invariant($"{fila}{letras[columna]}"), posiciones[columna], clase));
        }
    }

    private async Task<int> TipoDeAsiento(string nombre, int usuario, CancellationToken ct)
    {
        if (motor.UsaPostgreSql)
        {
            var db = motor.Postgres;
            var tipo = await db.TiposDeAsientos.SingleOrDefaultAsync(a => a.Nombre == nombre, ct);
            if (tipo is null)
            {
                tipo = new Postgre.TiposDeAsientos { Nombre = nombre, CreadoPor = usuario, Estatus = Activo };
                db.Add(tipo);
                await db.SaveChangesAsync(ct);
            }
            return tipo.Estatus == Activo ? tipo.IdTipoAsiento : throw new InvalidOperationException($"El tipo de asiento {nombre} está inactivo.");
        }
        else
        {
            var db = motor.Sql;
            var tipo = await db.TiposDeAsientos.SingleOrDefaultAsync(a => a.Nombre == nombre, ct);
            if (tipo is null)
            {
                tipo = new Sql.TiposDeAsientos { Nombre = nombre, CreadoPor = usuario, Estatus = Activo };
                db.Add(tipo);
                await db.SaveChangesAsync(ct);
            }
            return tipo.Estatus == Activo ? tipo.IdTipoAsiento : throw new InvalidOperationException($"El tipo de asiento {nombre} está inactivo.");
        }
    }

    private async Task RetirarHorariosDeEjemplo(int usuario, DateTime ahora, CancellationToken ct)
    {
        // La exclusión por ventas se aplica también a las ventas y boletos con baja lógica.
        if (motor.UsaPostgreSql)
        {
            var db = motor.Postgres;
            await db.Vuelos.Where(v => v.Estatus == Activo && v.SalidaProgramada > ahora && v.EstadoVuelo == "PROGRAMADO"
                && (v.NumeroVuelo.StartsWith(Prefijo) || v.NumeroVuelo.StartsWith(PrefijoDirecto)
                    || v.NumeroVuelo.StartsWith(PrefijoEscala) || v.NumeroVuelo.StartsWith(PrefijoRed) || v.NumeroVuelo.StartsWith("ZP0"))
                && !v.VentasDeBoletos.Any())
                .ExecuteUpdateAsync(s => s.SetProperty(v => v.Estatus, MotorDeDatos.Inactivo)
                    .SetProperty(v => v.EliminadoPor, usuario).SetProperty(v => v.FechaEliminacion, ahora), ct);
        }
        else
        {
            var db = motor.Sql;
            await db.Vuelos.Where(v => v.Estatus == Activo && v.SalidaProgramada > ahora && v.EstadoVuelo == "PROGRAMADO"
                && (v.NumeroVuelo.StartsWith(Prefijo) || v.NumeroVuelo.StartsWith(PrefijoDirecto)
                    || v.NumeroVuelo.StartsWith(PrefijoEscala) || v.NumeroVuelo.StartsWith(PrefijoRed) || v.NumeroVuelo.StartsWith("ZP0"))
                && !v.VentasDeBoletos.Any())
                .ExecuteUpdateAsync(s => s.SetProperty(v => v.Estatus, MotorDeDatos.Inactivo)
                    .SetProperty(v => v.EliminadoPor, usuario).SetProperty(v => v.FechaEliminacion, ahora), ct);
        }
    }
}
