SET NOCOUNT ON;

IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE object_id = OBJECT_ID(N'dbo.TarifasDeVuelos')
      AND name = N'IX_TarifasDeVuelos_IdVuelo'
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_TarifasDeVuelos_IdVuelo
        ON dbo.TarifasDeVuelos (IdVuelo)
        WITH (MAXDOP = 1);
END;
