USE [Aeropuerto];
GO

SELECT
    CONVERT(nvarchar(128),
        SERVERPROPERTY('ServerName')) AS Servidor,

    CASE SERVERPROPERTY('IsIntegratedSecurityOnly')
        WHEN 1 THEN 'Solo autenticacion de Windows'
        WHEN 0 THEN 'Windows y SQL Server'
    END AS ModoAutenticacion,

    CONVERT(nvarchar(40),
        CONNECTIONPROPERTY('auth_scheme')) AS AutenticacionSesion,

    DB_NAME() AS BaseDeDatos;
GO

SELECT COUNT(*) AS TotalTablas
FROM sys.tables
WHERE schema_id = SCHEMA_ID('dbo')
  AND is_ms_shipped = 0;