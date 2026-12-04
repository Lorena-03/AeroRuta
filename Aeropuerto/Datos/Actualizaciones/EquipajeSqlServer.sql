SET XACT_ABORT ON;
BEGIN TRANSACTION;

IF COL_LENGTH('dbo.Boletos', 'IdTipoEquipajeReserva') IS NULL
BEGIN
    ALTER TABLE dbo.Boletos ADD
        IdTipoEquipajeReserva int NULL,
        PesoEquipajeReservaKg decimal(8, 2) NULL,
        ImporteEquipajeReserva decimal(19, 4) NULL;
    EXEC sys.sp_executesql N'ALTER TABLE dbo.Boletos WITH CHECK ADD CONSTRAINT FK_Boletos_EquipajeReserva
        FOREIGN KEY (IdTipoEquipajeReserva) REFERENCES dbo.TiposDeEquipajes (IdTipoEquipaje);';
    EXEC sys.sp_executesql N'ALTER TABLE dbo.Boletos WITH CHECK ADD CONSTRAINT CK_Boletos_EquipajeReserva CHECK (
        (IdTipoEquipajeReserva IS NULL AND PesoEquipajeReservaKg IS NULL AND ImporteEquipajeReserva IS NULL)
        OR (IdTipoEquipajeReserva IS NOT NULL AND PesoEquipajeReservaKg IS NOT NULL
            AND ImporteEquipajeReserva IS NOT NULL AND PesoEquipajeReservaKg > 0 AND ImporteEquipajeReserva >= 0));';
END;

COMMIT TRANSACTION;
