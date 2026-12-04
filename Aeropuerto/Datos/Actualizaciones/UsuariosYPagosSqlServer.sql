SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
SET ANSI_PADDING ON;
SET ANSI_WARNINGS ON;
SET CONCAT_NULL_YIELDS_NULL ON;
SET ARITHABORT ON;
SET NUMERIC_ROUNDABORT OFF;
SET XACT_ABORT ON;
BEGIN TRANSACTION;

IF COL_LENGTH('dbo.Pasajeros','IdUsuario') IS NULL
    ALTER TABLE dbo.Pasajeros ADD IdUsuario int NULL;

IF OBJECT_ID('dbo.FK_Pasajeros_UsuarioPortal','F') IS NULL
    EXEC sys.sp_executesql N'ALTER TABLE dbo.Pasajeros WITH CHECK ADD CONSTRAINT FK_Pasajeros_UsuarioPortal
        FOREIGN KEY (IdUsuario) REFERENCES dbo.Usuarios (IdUsuario);';

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID('dbo.Pasajeros') AND name = 'UX_Pasajeros_IdUsuario')
    EXEC sys.sp_executesql N'CREATE UNIQUE INDEX UX_Pasajeros_IdUsuario ON dbo.Pasajeros (IdUsuario) WHERE IdUsuario IS NOT NULL;';

IF COL_LENGTH('dbo.Pagos','EsSimulado') IS NULL
    ALTER TABLE dbo.Pagos ADD EsSimulado bit NULL;

EXEC sys.sp_executesql N'
    INSERT dbo.Pasajeros (IdUsuario, Nombres, Apellidos, Correo, CreadoPor, Estatus)
    SELECT u.IdUsuario,
           LEFT(CASE WHEN datos.Espacio > 0 THEN LEFT(datos.Nombre, datos.Espacio - 1) ELSE datos.Nombre END, 100),
           LEFT(CASE WHEN datos.Espacio > 0 THEN LTRIM(SUBSTRING(datos.Nombre, datos.Espacio + 1, 180)) ELSE '''' END, 100),
           u.Correo, u.IdUsuario, ''ACTIVO''
    FROM dbo.Usuarios u
    CROSS APPLY (VALUES (LTRIM(RTRIM(u.NombreCompleto)), CHARINDEX('' '', LTRIM(RTRIM(u.NombreCompleto))))) datos(Nombre, Espacio)
    WHERE u.Estatus = ''ACTIVO''
      AND EXISTS (SELECT 1 FROM dbo.Roles r WHERE r.IdUsuario = u.IdUsuario AND r.Estatus = ''ACTIVO'' AND LOWER(r.Nombre) = ''cliente'')
      AND NOT EXISTS (SELECT 1 FROM dbo.Pasajeros p WITH (UPDLOCK, HOLDLOCK) WHERE p.IdUsuario = u.IdUsuario);';
COMMIT TRANSACTION;
