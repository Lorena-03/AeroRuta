# Aplicación web AeroRuta

Portal ASP.NET Core MVC con .NET 10, Entity Framework Core y dos proveedores de datos, SQL Server y Npgsql para PostgreSQL.

## Ejecución local

1. Prepara una base según el [orden de PostgreSQL](../Creacion_Aeropuerto_PostgreSQL/README.md) o la [guía de SQL Server](../Creacion_Aeropuerto_SQLserver/README.md).
2. En terminal, desde la raíz del repositorio, configura las conexiones con Secret Manager. Sustituye los valores de ejemplo por los de tu entorno.

```powershell
dotnet user-secrets set "ConnectionStrings:AeropuertoSqlServer" "Server=localhost;Database=Aeropuerto;Integrated Security=True;Encrypt=True" --project Aeropuerto/Aeropuerto.csproj
dotnet user-secrets set "ConnectionStrings:AeropuertoPostgreSql" "Host=localhost;Port=5432;Database=Aeropuerto;Username=aeropuerto_app;Password=<contraseña local>" --project Aeropuerto/Aeropuerto.csproj
dotnet run --project Aeropuerto/Aeropuerto.csproj --launch-profile https
```

3. Usa la URL local que imprime la aplicación. Puedes registrar una cuenta cliente en el portal. Para crear una cuenta administradora, usa el comando interactivo con el nombre del motor configurado.

```powershell
$env:ASPNETCORE_ENVIRONMENT = 'Development'
dotnet run --project Aeropuerto/Aeropuerto.csproj -- --crear-admin PostgreSql
```

Usa `SqlServer` como argumento para el otro motor. El portal guarda las contraseñas como hash. Para restablecer localmente la contraseña de una cuenta de la aplicación usa `--restablecer-clave` con el motor deseado.

## Cómo funciona el portal

- El rol asignado a la cuenta activa dirige al cliente al buscador o al administrador al panel.
- El flujo de compra registra pasajero, boletos, asientos, equipaje y pago simulado en el motor activo.
- **Mis vuelos** permite realizar check-in y consultar el pase de abordar.
- El cambio de motor comprueba la conectividad y requiere un nuevo inicio de sesión.
- Las [actualizaciones SQL](Datos/Actualizaciones/README.md) se aplican según la versión del esquema en una base existente.
