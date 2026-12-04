DO $$
DECLARE
    actor integer;
BEGIN
    PERFORM pg_advisory_xact_lock(11326001);
    IF NOT EXISTS (SELECT 1 FROM dbo."TiposDeTransportes" WHERE "Nombre" = 'Vehículo rentado') THEN
        SELECT a."CreadoPor" INTO actor FROM dbo."Aerolineas" a
        JOIN dbo."Usuarios" u ON u."IdUsuario" = a."CreadoPor" AND u."Estatus" = 'ACTIVO'
        WHERE a."CodigoICAO" = 'ZRY';
        IF actor IS NULL THEN
            RAISE EXCEPTION 'Falta un usuario activo de auditoría para el catálogo de AeroRuta.';
        END IF;
        PERFORM set_config('aeropuerto.usuario_id', actor::text, true);
        INSERT INTO dbo."TiposDeTransportes" ("Nombre", "Descripcion", "Estatus", "CreadoPor")
        VALUES ('Vehículo rentado', 'Consulta de renta de vehículo. El pasajero indica quién conduce.', 'ACTIVO', actor);
    END IF;
END $$;
SELECT "IdTipoTransporte", "Nombre", "Estatus"
FROM dbo."TiposDeTransportes" WHERE "Nombre" = 'Vehículo rentado';
