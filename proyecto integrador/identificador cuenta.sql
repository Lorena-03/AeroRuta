USE [master];
GO

-- Identificador de la cuenta Windows "Servicio de red".
IF NOT EXISTS (
    SELECT 1
    FROM sys.server_principals
    WHERE sid = 0x010100000000000514000000
)
BEGIN
    CREATE LOGIN [NT AUTHORITY\Servicio de red]
    FROM WINDOWS;
END;
GO

USE [Aeropuerto];
GO

DECLARE @Login sysname;
DECLARE @Usuario sysname;
DECLARE @SQL nvarchar(max);

SELECT @Login = name
FROM sys.server_principals
WHERE sid = 0x010100000000000514000000;

IF @Login IS NULL
    THROW 54001, 'No se encontro el login de Servicio de red.', 1;

SELECT @Usuario = name
FROM sys.database_principals
WHERE sid = 0x010100000000000514000000;

IF @Usuario IS NULL
BEGIN
    IF USER_ID(N'PuentePostgreSQL') IS NOT NULL
        THROW 54002,
            'PuentePostgreSQL ya existe con otra identidad. Revisar antes de continuar.',
            1;

    SET @SQL =
        N'CREATE USER [PuentePostgreSQL] FOR LOGIN '
        + QUOTENAME(@Login) + N';';

    EXEC sys.sp_executesql @SQL;

    SET @Usuario = N'PuentePostgreSQL';
END;

SET @SQL =
    N'GRANT CONNECT TO ' + QUOTENAME(@Usuario) + N';'
    + N'GRANT SELECT ON SCHEMA::dbo TO '
    + QUOTENAME(@Usuario) + N';';

EXEC sys.sp_executesql @SQL;

SELECT
    @Login AS CuentaWindows,
    @Usuario AS UsuarioEnAeropuerto,
    N'Conexion y lectura concedidas' AS Resultado;
GO