BEGIN;
SET LOCAL lock_timeout = '15s';
LOCK TABLE dbo."Usuarios", dbo."Roles" IN ACCESS EXCLUSIVE MODE;

ALTER TABLE dbo."Usuarios" ADD COLUMN "IdRol" integer;

DO $migracion$
DECLARE
    actor integer;
    rol_admin integer;
    rol_cliente integer;
BEGIN
    SELECT "IdUsuario" INTO actor FROM dbo."Usuarios" WHERE "NombreUsuario"='admin' AND "Estatus"='ACTIVO';
    SELECT min("IdRol") FILTER (WHERE lower("Nombre") IN ('administrador','admin','administracion','administración')),
           min("IdRol") FILTER (WHERE lower("Nombre")='cliente')
    INTO rol_admin, rol_cliente FROM dbo."Roles" WHERE "Estatus"='ACTIVO';

    IF actor IS NULL OR rol_admin IS NULL OR rol_cliente IS NULL THEN
        RAISE EXCEPTION 'Falta el actor o uno de los dos roles requeridos.';
    END IF;

    IF EXISTS (
        SELECT u."IdUsuario" FROM dbo."Usuarios" u
        LEFT JOIN dbo."Roles" r ON r."IdUsuario"=u."IdUsuario" AND r."Estatus"='ACTIVO'
        GROUP BY u."IdUsuario" HAVING count(r."IdRol")<>1
    ) THEN
        RAISE EXCEPTION 'Cada cuenta debe tener exactamente un rol vigente antes de migrar.';
    END IF;

    PERFORM set_config('aeropuerto.usuario_id', actor::text, true);

    UPDATE dbo."Usuarios" u SET "IdRol"=CASE
            WHEN lower(r."Nombre") IN ('administrador','admin','administracion','administración') THEN rol_admin
            ELSE rol_cliente END,
        "ModificadoPor"=actor, "FechaModificacion"=CURRENT_TIMESTAMP AT TIME ZONE 'UTC'
    FROM dbo."Roles" r WHERE r."IdUsuario"=u."IdUsuario" AND r."Estatus"='ACTIVO';

    UPDATE dbo."Roles" r
    SET "Nombre"=CASE r."IdRol" WHEN rol_admin THEN 'Administrador' WHEN rol_cliente THEN 'Cliente' ELSE r."Nombre" END,
        "Estatus"=CASE WHEN r."IdRol" IN (rol_admin,rol_cliente) THEN 'ACTIVO' ELSE 'INACTIVO' END,
        "ModificadoPor"=actor, "FechaModificacion"=CURRENT_TIMESTAMP AT TIME ZONE 'UTC'
    WHERE r."Estatus"='ACTIVO';

    EXECUTE format('ALTER TABLE dbo."Usuarios" ADD CONSTRAINT "CK_Usuarios_RolesPortal" CHECK ("IdRol" IN (%s,%s))', rol_admin, rol_cliente);
    EXECUTE format($ck$
        ALTER TABLE dbo."Roles" ADD CONSTRAINT "CK_Roles_CatalogoPortal" CHECK (
            ("IdRol"=%1$s AND "Estatus"='ACTIVO' AND "Nombre"='Administrador')
         OR ("IdRol"=%2$s AND "Estatus"='ACTIVO' AND "Nombre"='Cliente')
         OR ("IdRol" NOT IN (%1$s,%2$s) AND "Estatus"<>'ACTIVO'))
    $ck$, rol_admin, rol_cliente);
END $migracion$;

SET CONSTRAINTS ALL IMMEDIATE;
ALTER TABLE dbo."Usuarios" ALTER COLUMN "IdRol" SET NOT NULL;
ALTER TABLE dbo."Usuarios" ADD CONSTRAINT "FK_Usuarios_Roles" FOREIGN KEY ("IdRol") REFERENCES dbo."Roles" ("IdRol");
CREATE INDEX "IX_Usuarios_IdRol" ON dbo."Usuarios" ("IdRol");

ALTER TABLE dbo."Roles" DROP COLUMN "IdUsuario";
COMMENT ON TABLE dbo."Roles" IS 'Catálogo de roles que pueden compartir varios usuarios.';

SELECT r."IdRol",r."Nombre",count(u."IdUsuario") AS usuarios FROM dbo."Roles" r
LEFT JOIN dbo."Usuarios" u ON u."IdRol"=r."IdRol" WHERE r."Estatus"='ACTIVO'
GROUP BY r."IdRol",r."Nombre" ORDER BY r."IdRol";

COMMIT;
