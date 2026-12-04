SET NOCOUNT ON;
SET XACT_ABORT ON;

DECLARE @premium int = (SELECT IdClaseVuelo FROM dbo.ClasesDeVuelos WHERE Nombre = 'Premium' AND Estatus = 'ACTIVO');
DECLARE @actor int = (SELECT a.CreadoPor FROM dbo.Aerolineas a JOIN dbo.Usuarios u ON u.IdUsuario = a.CreadoPor
                      WHERE a.CodigoICAO = 'ZRY' AND u.Estatus = 'ACTIVO');
IF @premium IS NULL OR @actor IS NULL
    THROW 51000, 'Se requiere la clase Premium y un usuario activo del calendario de AeroRuta.', 1;

UPDATE s SET IdClaseVuelo = @premium, ModificadoPor = @actor, FechaModificacion = SYSUTCDATETIME()
FROM dbo.Asientos s
JOIN dbo.Aviones a ON a.IdAvion = s.IdAvion
JOIN dbo.ClasesDeVuelos c ON c.IdClaseVuelo = s.IdClaseVuelo
CROSS APPLY (VALUES (TRY_CONVERT(int, LEFT(s.Numero, PATINDEX('%[^0-9]%', s.Numero + 'X') - 1)))) n(Fila)
WHERE s.Estatus = 'ACTIVO' AND a.Estatus = 'ACTIVO' AND a.Matricula LIKE 'ARX-%' AND c.Nombre = 'Turista'
  AND ((a.Modelo = 'Airbus A320neo' AND n.Fila BETWEEN 1 AND 5) OR (a.Modelo = 'Boeing 787-9' AND n.Fila BETWEEN 7 AND 10))
  AND NOT EXISTS (SELECT 1 FROM dbo.Boletos b WHERE b.IdAsiento = s.IdAsiento)
OPTION (LOOP JOIN, MAXDOP 1, MAX_GRANT_PERCENT = 0.1);

SELECT @@ROWCOUNT AS AsientosPremiumActualizados;
