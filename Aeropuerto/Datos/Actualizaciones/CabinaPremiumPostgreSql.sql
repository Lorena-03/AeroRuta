DO $$
DECLARE
    premium integer := (SELECT "IdClaseVuelo" FROM dbo."ClasesDeVuelos" WHERE "Nombre" = 'Premium' AND "Estatus" = 'ACTIVO');
    actor integer := (SELECT a."CreadoPor" FROM dbo."Aerolineas" a JOIN dbo."Usuarios" u ON u."IdUsuario" = a."CreadoPor"
                      WHERE a."CodigoICAO" = 'ZRY' AND u."Estatus" = 'ACTIVO');
    actualizados integer;
BEGIN
    IF premium IS NULL OR actor IS NULL THEN
        RAISE EXCEPTION 'Se requiere la clase Premium y un usuario activo del calendario de AeroRuta.';
    END IF;
    PERFORM set_config('aeropuerto.usuario_id', actor::text, true);

    UPDATE dbo."Asientos" s
    SET "IdClaseVuelo" = premium, "ModificadoPor" = actor, "FechaModificacion" = CURRENT_TIMESTAMP AT TIME ZONE 'UTC'
    FROM dbo."Aviones" a, dbo."ClasesDeVuelos" c
    WHERE a."IdAvion" = s."IdAvion" AND c."IdClaseVuelo" = s."IdClaseVuelo" AND s."Estatus" = 'ACTIVO'
      AND a."Estatus" = 'ACTIVO' AND a."Matricula" LIKE 'ARX-%' AND c."Nombre" = 'Turista'
      AND ((a."Modelo" = 'Airbus A320neo' AND substring(s."Numero" FROM '^[0-9]{1,3}')::integer BETWEEN 1 AND 5)
        OR (a."Modelo" = 'Boeing 787-9' AND substring(s."Numero" FROM '^[0-9]{1,3}')::integer BETWEEN 7 AND 10))
      AND NOT EXISTS (SELECT 1 FROM dbo."Boletos" b WHERE b."IdAsiento" = s."IdAsiento");
    GET DIAGNOSTICS actualizados = ROW_COUNT;
    RAISE NOTICE 'Asientos Premium actualizados: %', actualizados;
END $$;
