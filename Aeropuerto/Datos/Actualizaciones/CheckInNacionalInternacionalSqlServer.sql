SET XACT_ABORT ON;
SET LOCK_TIMEOUT 5000;

BEGIN TRANSACTION;

IF COLUMNPROPERTY(OBJECT_ID('dbo.CheckIns'), 'IdIdentificacionPasajero', 'AllowsNull') = 0
    ALTER TABLE dbo.CheckIns ALTER COLUMN IdIdentificacionPasajero int NULL;

IF COLUMNPROPERTY(OBJECT_ID('dbo.IdentificacionesDePasajeros'), 'AutoridadEmisora', 'AllowsNull') = 0
    ALTER TABLE dbo.IdentificacionesDePasajeros ALTER COLUMN AutoridadEmisora varchar(100) NULL;

COMMIT TRANSACTION;
