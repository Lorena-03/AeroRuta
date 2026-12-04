SET NOCOUNT ON;
SET XACT_ABORT ON;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
BEGIN TRANSACTION;

-- Tarifas orientativas del catálogo. Autobús por pasajero, taxi por vehículo y renta por día.
DECLARE @actor int = (
    SELECT a.CreadoPor FROM dbo.Aerolineas a
    JOIN dbo.Usuarios u ON u.IdUsuario = a.CreadoPor AND u.Estatus = 'ACTIVO'
    WHERE a.CodigoICAO = 'ZRY'
);
IF @actor IS NULL
    THROW 51000, N'Falta un usuario activo de auditoría para las tarifas de AeroRuta.', 1;

DECLARE @referencias table (
    Iata char(3) PRIMARY KEY, Moneda char(3), Destino nvarchar(120), Km decimal(8, 2), Minutos int,
    Autobus decimal(19, 4), Taxi decimal(19, 4), Renta decimal(19, 4)
);
INSERT @referencias (Iata, Moneda, Destino, Km, Minutos, Autobus, Taxi, Renta) VALUES
    (N'MEX', N'MXN', N'Centro de Ciudad de México', 11, 35, 30, 650, 890),
    (N'MTY', N'MXN', N'Centro de Monterrey', 31, 45, 50, 520, 840),
    (N'GDL', N'MXN', N'Centro de Guadalajara', 23, 40, 55, 470, 790),
    (N'CUN', N'MXN', N'Centro de Cancún', 20, 35, 145, 810, 990),
    (N'LAX', N'USD', N'Union Station, Los Ángeles', 32, 55, 12.75, 68, 66),
    (N'JFK', N'USD', N'Centro de Manhattan', 29, 60, 22, 70, 76),
    (N'YYZ', N'CAD', N'Centro de Toronto', 29, 55, 11, 65, 74),
    (N'YVR', N'CAD', N'Centro de Vancouver', 15, 32, 9.5, 46, 67),
    (N'MAD', N'EUR', N'Centro de Madrid', 16, 35, 5, 33, 49),
    (N'BCN', N'EUR', N'Plaça de Catalunya, Barcelona', 16, 40, 7.75, 38, 54),
    (N'LHR', N'GBP', N'Victoria, Londres', 28, 60, 12, 88, 58),
    (N'MAN', N'GBP', N'Centro de Manchester', 16, 40, 5, 36, 45),
    (N'HND', N'JPY', N'Estación de Tokio', 20, 45, 1200, 6900, 8900),
    (N'NRT', N'JPY', N'Estación de Tokio', 69, 85, 1500, 26000, 9800);

IF EXISTS (
    SELECT 1 FROM @referencias c JOIN dbo.Aeropuertos a ON a.CodigoIATA = c.Iata AND a.Estatus = 'ACTIVO'
    WHERE NOT EXISTS (SELECT 1 FROM dbo.Monedas m WHERE m.CodigoISO3 = c.Moneda AND m.Estatus = 'ACTIVO')
)
    THROW 51000, N'Falta una moneda activa para una tarifa de transporte de AeroRuta.', 1;

INSERT dbo.RutasDeTransportes (IdAeropuerto, Nombre, Origen, Destino, DuracionMinutos, DistanciaKm, CreadoPor, Estatus)
SELECT a.IdAeropuerto, 'Llegada AeroRuta ' + c.Iata, 'Aeropuerto ' + c.Iata, c.Destino, c.Minutos, c.Km, @actor, 'ACTIVO'
FROM @referencias c JOIN dbo.Aeropuertos a ON a.CodigoIATA = c.Iata AND a.Estatus = 'ACTIVO'
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.RutasDeTransportes r
    WHERE r.IdAeropuerto = a.IdAeropuerto AND r.Nombre = 'Llegada AeroRuta ' + c.Iata
)
OPTION (LOOP JOIN, MAXDOP 1, MAX_GRANT_PERCENT = 0.1);

INSERT dbo.TarifasDeTransportes (IdRutaTransporte, Nombre, Precio, IdMoneda, VigenciaInicio, CreadoPor, Estatus)
SELECT r.IdRutaTransporte, f.Nombre, f.Precio, m.IdMoneda, CONVERT(date, SYSDATETIME()), @actor, 'ACTIVO'
FROM @referencias c
JOIN dbo.Aeropuertos a ON a.CodigoIATA = c.Iata AND a.Estatus = 'ACTIVO'
JOIN dbo.RutasDeTransportes r ON r.IdAeropuerto = a.IdAeropuerto
    AND r.Nombre = 'Llegada AeroRuta ' + c.Iata AND r.Estatus = 'ACTIVO'
JOIN dbo.Monedas m ON m.CodigoISO3 = c.Moneda AND m.Estatus = 'ACTIVO'
CROSS APPLY (VALUES (N'Autobús', c.Autobus), (N'Taxi', c.Taxi), (N'Vehículo rentado', c.Renta)) f(Nombre, Precio)
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.TarifasDeTransportes t
    WHERE t.IdRutaTransporte = r.IdRutaTransporte AND t.Nombre = f.Nombre
)
OPTION (LOOP JOIN, MAXDOP 1, MAX_GRANT_PERCENT = 0.1);

-- Las tarifas referenciadas por reservas previas conservan su precio y vigencia.
UPDATE t SET Estatus = 'INACTIVO', ModificadoPor = @actor, FechaModificacion = SYSUTCDATETIME()
FROM dbo.TarifasDeTransportes t
WHERE t.Nombre = 'Tarifa DEMO' AND t.Estatus = 'ACTIVO'
  AND NOT EXISTS (SELECT 1 FROM dbo.ReservasDeTransportes b WHERE b.IdTarifaTransporte = t.IdTarifaTransporte)
OPTION (LOOP JOIN, MAXDOP 1, MAX_GRANT_PERCENT = 0.1);

COMMIT TRANSACTION;
