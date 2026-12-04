-- Ejecuta dentro de Aeropuerto para verificar la sesión y los permisos.
-- Para comprobar Visual Studio, conéctate como aeropuerto_app y ejecuta el mismo archivo.
SELECT current_database() AS base_de_datos,
       session_user AS usuario_de_conexion,
       current_user AS rol_activo,
       inet_server_addr() AS servidor,
       inet_server_port() AS puerto,
       current_setting('server_version') AS version_postgresql,
       (SELECT ssl FROM pg_stat_ssl WHERE pid = pg_backend_pid()) AS cifrado_ssl;

SELECT count(*) AS tablas_en_dbo
FROM information_schema.tables
WHERE table_schema = 'dbo' AND table_type = 'BASE TABLE';

SELECT has_schema_privilege(current_user, 'dbo', 'USAGE') AS acceso_al_esquema,
       has_table_privilege(current_user, 'dbo."Vuelos"', 'SELECT') AS puede_consultar_vuelos,
       has_table_privilege(current_user, 'dbo."Boletos"', 'INSERT') AS puede_registrar_boletos,
       has_table_privilege(current_user, 'dbo."CheckIns"', 'UPDATE') AS puede_actualizar_check_in;

