SET NOCOUNT ON;
SET XACT_ABORT ON;
BEGIN TRANSACTION;

IF NOT EXISTS (SELECT 1 FROM dbo.TiposDeTransportes WITH (UPDLOCK, HOLDLOCK) WHERE Nombre = N'Vehículo rentado')
BEGIN
    DECLARE @actor int = (
        SELECT a.CreadoPor FROM dbo.Aerolineas a
        JOIN dbo.Usuarios u ON u.IdUsuario = a.CreadoPor AND u.Estatus = 'ACTIVO'
        WHERE a.CodigoICAO = 'ZRY'
    );
    IF @actor IS NULL
        THROW 51000, 'Falta un usuario activo de auditoría para el catálogo de AeroRuta.', 1;

    INSERT dbo.TiposDeTransportes (Nombre, Descripcion, Estatus, CreadoPor)
    VALUES (N'Vehículo rentado', N'Consulta de renta de vehículo. El pasajero indica quién conduce.', 'ACTIVO', @actor);
END;

SELECT IdTipoTransporte, Nombre, Estatus FROM dbo.TiposDeTransportes WHERE Nombre = N'Vehículo rentado';
COMMIT;
