-- Ejecuta dentro de Aeropuerto con la cuenta propietaria de la base.
-- Si se creó un usuario nuevo, asígnale una contraseña desde pgAdmin.
-- En Visual Studio, guarda la conexión en ConnectionStrings:AeropuertoPostgreSql
-- mediante Administrar secretos de usuario. Usa Host, Port, Database, Username y Password.
BEGIN;

DO $conexion$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'aeropuerto_app') THEN
        CREATE ROLE aeropuerto_app LOGIN;
    END IF;
    EXECUTE format('GRANT CONNECT ON DATABASE %I TO aeropuerto_app', current_database());
END
$conexion$;

GRANT USAGE ON SCHEMA dbo TO aeropuerto_app;
GRANT SELECT ON ALL TABLES IN SCHEMA dbo TO aeropuerto_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA dbo TO aeropuerto_app;

DO $permisos$
DECLARE tabla record;
BEGIN
    FOR tabla IN SELECT tablename FROM pg_tables WHERE schemaname = 'dbo' LOOP
        EXECUTE format('GRANT INSERT, UPDATE ON TABLE dbo.%I TO aeropuerto_app', tabla.tablename);
    END LOOP;
END
$permisos$;

COMMIT;

