BEGIN;

SET LOCAL lock_timeout = '5s';

ALTER TABLE dbo."CheckIns" ALTER COLUMN "IdIdentificacionPasajero" DROP NOT NULL;
ALTER TABLE dbo."IdentificacionesDePasajeros" ALTER COLUMN "AutoridadEmisora" DROP NOT NULL;

COMMIT;
