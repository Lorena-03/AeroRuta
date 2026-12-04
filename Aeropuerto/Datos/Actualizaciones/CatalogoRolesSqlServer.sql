SET NOCOUNT ON;
SET XACT_ABORT ON;
SET LOCK_TIMEOUT 15000;
BEGIN TRANSACTION;

IF COL_LENGTH('dbo.Usuarios', 'IdRol') IS NOT NULL OR COL_LENGTH('dbo.Roles', 'IdUsuario') IS NULL
    THROW 51000, N'Esta actualización requiere el esquema anterior sin Usuarios.IdRol.', 1;

ALTER TABLE dbo.Usuarios ADD IdRol int NULL;
GO

DECLARE @actor int = (SELECT IdUsuario FROM dbo.Usuarios WHERE NombreUsuario = N'admin' AND Estatus = 'ACTIVO');
DECLARE @admin int, @cliente int;
SELECT @admin = MIN(CASE WHEN LOWER(Nombre) IN (N'administrador',N'admin',N'administracion',N'administración') THEN IdRol END),
       @cliente = MIN(CASE WHEN LOWER(Nombre) = N'cliente' THEN IdRol END)
FROM dbo.Roles WITH (UPDLOCK, HOLDLOCK)
WHERE Estatus = 'ACTIVO';

IF @actor IS NULL OR @admin IS NULL OR @cliente IS NULL
    THROW 51001, N'Falta el actor o uno de los dos roles requeridos.', 1;

IF EXISTS (
    SELECT u.IdUsuario FROM dbo.Usuarios u
    LEFT JOIN dbo.Roles r ON r.IdUsuario = u.IdUsuario AND r.Estatus = 'ACTIVO'
    GROUP BY u.IdUsuario HAVING COUNT(r.IdRol) <> 1
)
    THROW 51002, N'Cada cuenta debe tener exactamente un rol vigente antes de migrar.', 1;

UPDATE u SET IdRol = CASE
        WHEN LOWER(r.Nombre) IN (N'administrador',N'admin',N'administracion',N'administración') THEN @admin
        ELSE @cliente END,
    ModificadoPor = @actor, FechaModificacion = SYSUTCDATETIME()
FROM dbo.Usuarios u
JOIN dbo.Roles r ON r.IdUsuario = u.IdUsuario AND r.Estatus = 'ACTIVO';

UPDATE dbo.Roles
SET Nombre = CASE IdRol WHEN @admin THEN N'Administrador' WHEN @cliente THEN N'Cliente' ELSE Nombre END,
    Estatus = CASE WHEN IdRol IN (@admin,@cliente) THEN 'ACTIVO' ELSE 'INACTIVO' END,
    ModificadoPor = @actor, FechaModificacion = SYSUTCDATETIME()
WHERE Estatus = 'ACTIVO';

ALTER TABLE dbo.Usuarios ALTER COLUMN IdRol int NOT NULL;
ALTER TABLE dbo.Usuarios WITH CHECK ADD CONSTRAINT FK_Usuarios_Roles
    FOREIGN KEY (IdRol) REFERENCES dbo.Roles (IdRol);
CREATE INDEX IX_Usuarios_IdRol ON dbo.Usuarios (IdRol);

DECLARE @a nvarchar(12) = CONVERT(nvarchar(12),@admin), @c nvarchar(12) = CONVERT(nvarchar(12),@cliente);
DECLARE @roles nvarchar(max) = N'ALTER TABLE dbo.Usuarios WITH CHECK ADD CONSTRAINT CK_Usuarios_RolesPortal CHECK (IdRol IN ('+@a+N','+@c+N'));
ALTER TABLE dbo.Roles WITH CHECK ADD CONSTRAINT CK_Roles_CatalogoPortal CHECK (
       (IdRol='+@a+N' AND Estatus=''ACTIVO'' AND Nombre COLLATE Latin1_General_100_BIN2=''Administrador'')
    OR (IdRol='+@c+N' AND Estatus=''ACTIVO'' AND Nombre COLLATE Latin1_General_100_BIN2=''Cliente'')
    OR (IdRol NOT IN ('+@a+N','+@c+N') AND Estatus<>''ACTIVO''));';
EXEC sys.sp_executesql @roles;

ALTER TABLE dbo.Roles DROP CONSTRAINT FK__Roles__IdUsuario__795DFB40;
DROP INDEX IF EXISTS UX_Roles_IdUsuario ON dbo.Roles;
DROP INDEX IF EXISTS Roles_index_0 ON dbo.Roles;
ALTER TABLE dbo.Roles DROP COLUMN IdUsuario;

SELECT r.IdRol,r.Nombre,COUNT(u.IdUsuario) AS usuarios FROM dbo.Roles r
LEFT JOIN dbo.Usuarios u ON u.IdRol=r.IdRol WHERE r.Estatus='ACTIVO'
GROUP BY r.IdRol,r.Nombre ORDER BY r.IdRol;

COMMIT TRANSACTION;
