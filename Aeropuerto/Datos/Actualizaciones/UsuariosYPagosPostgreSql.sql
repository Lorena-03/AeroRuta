BEGIN;

ALTER TABLE dbo."Pasajeros" ADD COLUMN IF NOT EXISTS "IdUsuario" integer REFERENCES dbo."Usuarios" ("IdUsuario");
CREATE UNIQUE INDEX IF NOT EXISTS "UX_Pasajeros_IdUsuario" ON dbo."Pasajeros" ("IdUsuario") WHERE "IdUsuario" IS NOT NULL;
ALTER TABLE dbo."Pagos" ADD COLUMN IF NOT EXISTS "EsSimulado" boolean;

INSERT INTO dbo."Pasajeros" ("IdUsuario", "Nombres", "Apellidos", "Correo", "CreadoPor", "Estatus")
SELECT u."IdUsuario", LEFT(split_part(trim(u."NombreCompleto"), ' ', 1), 100),
       LEFT(CASE WHEN strpos(trim(u."NombreCompleto"), ' ') > 0
           THEN ltrim(substr(trim(u."NombreCompleto"), strpos(trim(u."NombreCompleto"), ' ') + 1)) ELSE '' END, 100),
       u."Correo", u."IdUsuario", 'ACTIVO'
FROM dbo."Usuarios" u
WHERE u."Estatus" = 'ACTIVO' AND EXISTS (
    SELECT 1 FROM dbo."Roles" r WHERE r."IdUsuario" = u."IdUsuario" AND r."Estatus" = 'ACTIVO' AND lower(r."Nombre") = 'cliente')
ON CONFLICT ("IdUsuario") WHERE ("IdUsuario" IS NOT NULL) DO NOTHING;

COMMIT;
