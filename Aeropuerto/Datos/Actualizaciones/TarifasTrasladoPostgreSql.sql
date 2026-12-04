BEGIN;

DO $$
DECLARE
    actor integer;
    referencias jsonb := $catalogo$
[   {"iata":"MEX","moneda":"MXN","destino":"Centro de Ciudad de México","km":11,"minutos":35,"bus":30,"taxi":650,"renta":890},
        {"iata":"MTY","moneda":"MXN","destino":"Centro de Monterrey","km":31,"minutos":45,"bus":50,"taxi":520,"renta":840},
        {"iata":"GDL","moneda":"MXN","destino":"Centro de Guadalajara","km":23,"minutos":40,"bus":55,"taxi":470,"renta":790},
        {"iata":"CUN","moneda":"MXN","destino":"Centro de Cancún","km":20,"minutos":35,"bus":145,"taxi":810,"renta":990},
        {"iata":"LAX","moneda":"USD","destino":"Union Station, Los Ángeles","km":32,"minutos":55,"bus":12.75,"taxi":68,"renta":66},
        {"iata":"JFK","moneda":"USD","destino":"Centro de Manhattan","km":29,"minutos":60,"bus":22,"taxi":70,"renta":76},
        {"iata":"YYZ","moneda":"CAD","destino":"Centro de Toronto","km":29,"minutos":55,"bus":11,"taxi":65,"renta":74},
        {"iata":"YVR","moneda":"CAD","destino":"Centro de Vancouver","km":15,"minutos":32,"bus":9.5,"taxi":46,"renta":67},
        {"iata":"MAD","moneda":"EUR","destino":"Centro de Madrid","km":16,"minutos":35,"bus":5,"taxi":33,"renta":49},
        {"iata":"BCN","moneda":"EUR","destino":"Plaça de Catalunya, Barcelona","km":16,"minutos":40,"bus":7.75,"taxi":38,"renta":54},
        {"iata":"LHR","moneda":"GBP","destino":"Victoria, Londres","km":28,"minutos":60,"bus":12,"taxi":88,"renta":58},
        {"iata":"MAN","moneda":"GBP","destino":"Centro de Manchester","km":16,"minutos":40,"bus":5,"taxi":36,"renta":45},
        {"iata":"HND","moneda":"JPY","destino":"Estación de Tokio","km":20,"minutos":45,"bus":1200,"taxi":6900,"renta":8900},
        {"iata":"NRT","moneda":"JPY","destino":"Estación de Tokio","km":69,"minutos":85,"bus":1500,"taxi":26000,"renta":9800}]
    $catalogo$::jsonb;
BEGIN
    PERFORM pg_advisory_xact_lock(11326001);
    SELECT a."CreadoPor" INTO actor FROM dbo."Aerolineas" a
    JOIN dbo."Usuarios" u ON u."IdUsuario" = a."CreadoPor" AND u."Estatus" = 'ACTIVO'
    WHERE a."CodigoICAO" = 'ZRY';
    IF actor IS NULL THEN
        RAISE EXCEPTION 'Falta un usuario activo de auditoría para las tarifas de AeroRuta.';
    END IF;
    PERFORM set_config('aeropuerto.usuario_id', actor::text, true);

    IF EXISTS (
        SELECT 1 FROM jsonb_to_recordset(referencias) AS c(iata text, moneda text)
        JOIN dbo."Aeropuertos" a ON a."CodigoIATA" = c.iata AND a."Estatus" = 'ACTIVO'
        WHERE NOT EXISTS (SELECT 1 FROM dbo."Monedas" m WHERE m."CodigoISO3" = c.moneda AND m."Estatus" = 'ACTIVO')
    ) THEN
        RAISE EXCEPTION 'Falta una moneda activa para una tarifa de transporte de AeroRuta.';
    END IF;

    INSERT INTO dbo."RutasDeTransportes" ("IdAeropuerto", "Nombre", "Origen", "Destino", "DuracionMinutos", "DistanciaKm", "CreadoPor", "Estatus")
    SELECT a."IdAeropuerto", 'Llegada AeroRuta ' || c.iata, 'Aeropuerto ' || c.iata, c.destino, c.minutos, c.km, actor, 'ACTIVO'
    FROM jsonb_to_recordset(referencias) AS c(iata text, destino text, km numeric, minutos integer)
    JOIN dbo."Aeropuertos" a ON a."CodigoIATA" = c.iata AND a."Estatus" = 'ACTIVO'
    WHERE NOT EXISTS (
        SELECT 1 FROM dbo."RutasDeTransportes" r
        WHERE r."IdAeropuerto" = a."IdAeropuerto" AND r."Nombre" = 'Llegada AeroRuta ' || c.iata
    );

    -- Autobús por pasajero, taxi por vehículo y renta por día.
    INSERT INTO dbo."TarifasDeTransportes" ("IdRutaTransporte", "Nombre", "Precio", "IdMoneda", "VigenciaInicio", "CreadoPor", "Estatus")
    SELECT r."IdRutaTransporte", f.nombre, f.precio, m."IdMoneda", (CURRENT_TIMESTAMP AT TIME ZONE 'America/Mexico_City')::date, actor, 'ACTIVO'
    FROM jsonb_to_recordset(referencias) AS c(iata text, moneda text, bus numeric, taxi numeric, renta numeric)
    JOIN dbo."Aeropuertos" a ON a."CodigoIATA" = c.iata AND a."Estatus" = 'ACTIVO'
    JOIN dbo."RutasDeTransportes" r ON r."IdAeropuerto" = a."IdAeropuerto"
        AND r."Nombre" = 'Llegada AeroRuta ' || c.iata AND r."Estatus" = 'ACTIVO'
    JOIN dbo."Monedas" m ON m."CodigoISO3" = c.moneda AND m."Estatus" = 'ACTIVO'
    CROSS JOIN LATERAL (VALUES ('Autobús', c.bus), ('Taxi', c.taxi), ('Vehículo rentado', c.renta)) f(nombre, precio)
    WHERE NOT EXISTS (
        SELECT 1 FROM dbo."TarifasDeTransportes" t
        WHERE t."IdRutaTransporte" = r."IdRutaTransporte" AND t."Nombre" = f.nombre
    );

    -- Las tarifas referenciadas por reservas previas conservan su precio y vigencia.
    UPDATE dbo."TarifasDeTransportes" t SET "Estatus" = 'INACTIVO'
    WHERE t."Nombre" = 'Tarifa DEMO' AND t."Estatus" = 'ACTIVO'
      AND NOT EXISTS (SELECT 1 FROM dbo."ReservasDeTransportes" b WHERE b."IdTarifaTransporte" = t."IdTarifaTransporte");
END $$;

COMMIT;
