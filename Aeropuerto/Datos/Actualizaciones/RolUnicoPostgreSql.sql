BEGIN;
SET LOCAL lock_timeout = '10s';
LOCK TABLE dbo."Usuarios" IN SHARE MODE;
LOCK TABLE dbo."Roles" IN SHARE ROW EXCLUSIVE MODE;

DO $$
BEGIN
    IF EXISTS (
        SELECT u."IdUsuario"
        FROM dbo."Usuarios" u
        LEFT JOIN dbo."Roles" r ON r."IdUsuario" = u."IdUsuario"
        GROUP BY u."IdUsuario"
        HAVING COUNT(r."IdRol") <> 1
    ) THEN
        RAISE EXCEPTION 'Revisa las cuentas sin rol o con más de un rol antes de aplicar la regla.';
    END IF;
END $$;

CREATE UNIQUE INDEX IF NOT EXISTS "UX_Roles_IdUsuario" ON dbo."Roles" ("IdUsuario");

COMMIT;
