BEGIN;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_schema = 'dbo'
        AND table_name = 'Boletos' AND column_name = 'IdTipoEquipajeReserva') THEN
        ALTER TABLE dbo."Boletos"
          ADD COLUMN "IdTipoEquipajeReserva" integer REFERENCES dbo."TiposDeEquipajes" ("IdTipoEquipaje"),
          ADD COLUMN "PesoEquipajeReservaKg" numeric(8, 2),
          ADD COLUMN "ImporteEquipajeReserva" numeric(19, 4);
        ALTER TABLE dbo."Boletos" ADD CONSTRAINT "CK_Boletos_EquipajeReserva" CHECK (
            ("IdTipoEquipajeReserva" IS NULL AND "PesoEquipajeReservaKg" IS NULL AND "ImporteEquipajeReserva" IS NULL)
            OR ("IdTipoEquipajeReserva" IS NOT NULL AND "PesoEquipajeReservaKg" IS NOT NULL
                AND "ImporteEquipajeReserva" IS NOT NULL AND "PesoEquipajeReservaKg" > 0 AND "ImporteEquipajeReserva" >= 0));
    END IF;
END $$;

COMMIT;
