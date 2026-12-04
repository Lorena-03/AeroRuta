SET NOCOUNT ON;
SET XACT_ABORT ON;
SET LOCK_TIMEOUT 10000;
BEGIN TRANSACTION;

IF EXISTS (
    SELECT u.IdUsuario
    FROM dbo.Usuarios u WITH (HOLDLOCK)
    LEFT JOIN dbo.Roles r WITH (UPDLOCK, HOLDLOCK) ON r.IdUsuario = u.IdUsuario
    GROUP BY u.IdUsuario
    HAVING COUNT(r.IdRol) <> 1
)
    THROW 51000, N'Revisa las cuentas sin rol o con más de un rol antes de aplicar la regla.', 1;

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID('dbo.Roles') AND name = 'UX_Roles_IdUsuario'
)
    CREATE UNIQUE INDEX UX_Roles_IdUsuario ON dbo.Roles (IdUsuario);

COMMIT TRANSACTION;
