-- Instalar el complemento una sola vez, despues de crear el esquema normalizado.
-- Lotes internos dentro de UNA transaccion: un error revierte la instalacion completa.
SET NOCOUNT ON;
SET XACT_ABORT ON;
IF DB_NAME() IN ('master','model','msdb','tempdb') THROW 53010,'Selecciona la base nueva del modelo normalizado.',1;
IF (SELECT compatibility_level FROM sys.databases WHERE database_id=DB_ID())<130 THROW 53011,'Se requiere compatibilidad 130 o superior.',1;
IF (SELECT COUNT(*) FROM sys.tables WHERE schema_id=SCHEMA_ID('dbo') AND name IN (N'Usuarios',N'Roles',N'Permisos',N'BitacorasDeCambios',N'Paises',N'Estados',N'Ciudades',N'Aeropuertos',N'Terminales',N'Salas',N'Puertas',N'Pistas',N'ZonasRestringidas',N'TiposDeAsientos',N'ClasesDeVuelos',N'TiposDeEquipajes',N'TiposDeDocumentaciones',N'TiposDeCheckIns',N'TiposDePagos',N'TiposDeAseguradoras',N'TiposDeEstacionamientos',N'TiposDeTransportes',N'TiposDeTiendas',N'TiposDeClientes',N'TiposDeProductos',N'TiposDeProveedores',N'Aerolineas',N'OperacionesDeAerolineasEnTerminales',N'Aviones',N'Asientos',N'Vuelos',N'Escalas',N'TarifasDeVuelos',N'AsignacionesDePuertas',N'DatosFiscales',N'Pasajeros',N'MotivosDeViajes',N'Equipajes',N'Documentaciones',N'Boletos',N'CheckIns',N'FiltrosDeSeguridad',N'Migraciones',N'Aseguradoras',N'PolizasDeSeguros',N'Pagos',N'Facturas',N'VentasDeBoletos',N'Aduanas',N'Estacionamientos',N'UsosDeEstacionamientos',N'AbonosDeEstacionamientos',N'TarifasDeEstacionamientos',N'AccesosDeEstacionamientos',N'ConveniosDeEstacionamientos',N'Transportes',N'Conductores',N'RutasDeTransportes',N'ParadasDeTransportes',N'TarifasDeTransportes',N'ServiciosDeTransportes',N'AutorizacionesDeTransportes',N'AgenciasDeViajes',N'Sucursales',N'AgentesDeViajes',N'PaquetesDeViajes',N'ReservasDeAgencias',N'DetallesDeReservas',N'ConveniosDeAgenciasConAerolineas',N'ComisionesDeAgencias',N'ConveniosDeTransportes',N'ReservasDeTransportes',N'ReservasDeEstacionamientos',N'Horarios',N'Empleados',N'Departamentos',N'Puestos',N'DepartamentosPuestos',N'EmpleadosPuestos',N'CredencialesDeEmpleados',N'RegistrosDeAccesos',N'Tripulaciones',N'Tiendas',N'Clientes',N'Productos',N'Proveedores',N'ComprasDeProductos',N'DetallesDePedidos',N'DetallesDeComprasDeProductos',N'VentasDeProductos',N'DetallesDeVentasDeProductos',N'DetallesDeFacturas',N'NotasDeCreditos',N'DetallesDeNotasDeCreditos',N'Impuestos',N'ImpuestosDeDetallesDeFacturas',N'ContratosDeTelecomunicaciones',N'LineasTelefonicas',N'Telefonos',N'Llamadas',N'RedesDeInternet',N'PuntosDeAcceso',N'PoliticasDeAccesos',N'SesionesDeInternet',N'DefinicionesDePermisos',N'DetallesDeCambios',N'Ventas',N'DiasDeSemanas',N'HorariosDias',N'CodigosPostales',N'Monedas',N'TiposDeIdentificaciones',N'IdentificacionesDePasajeros'))<>113 THROW 53012,'Faltan tablas del esquema normalizado de 113 tablas.',1;
BEGIN TRY
 BEGIN TRANSACTION;
 EXEC sys.sp_executesql N'-- Aplicar DESPUES de 01_Crear_Estructura_Normalizada_SQLServer.sql, en la misma base nueva.
-- SQL Server 2016 SP1+ y compatibilidad >=130. No ejecutar sobre el esquema anterior.
-- Este complemento no contiene cargas ni elimina datos. No instala auditoria automatica.
SET NOCOUNT ON;';
 EXEC sys.sp_executesql N'CREATE OR ALTER VIEW dbo.vImportesDeDetallesDeFacturas AS
SELECT d.*, CONVERT(decimal(19,4),ROUND(d.Cantidad*d.PrecioUnitario-d.Descuento,m.Decimales)) AS SubtotalLinea
FROM dbo.DetallesDeFacturas d JOIN dbo.Facturas f ON f.IdFactura=d.IdFactura JOIN dbo.Monedas m ON m.IdMoneda=f.IdMoneda;';
 EXEC sys.sp_executesql N'CREATE OR ALTER VIEW dbo.vImportesDeImpuestos AS
SELECT i.*,CONVERT(decimal(19,4),ROUND(i.BaseGravable*i.TasaAplicada,m.Decimales)) AS Importe
FROM dbo.ImpuestosDeDetallesDeFacturas i JOIN dbo.DetallesDeFacturas d ON d.IdDetalleFactura=i.IdDetalleFactura JOIN dbo.Facturas f ON f.IdFactura=d.IdFactura JOIN dbo.Monedas m ON m.IdMoneda=f.IdMoneda;';
 EXEC sys.sp_executesql N'CREATE OR ALTER VIEW dbo.vTotalesDeFacturas AS
WITH netos AS (SELECT IdFactura,CONVERT(decimal(19,4),SUM(SubtotalLinea)) AS Subtotal FROM dbo.vImportesDeDetallesDeFacturas WHERE Estatus<>''ELIMINADO'' GROUP BY IdFactura),
impuestos AS (SELECT d.IdFactura,CONVERT(decimal(19,4),SUM(i.Importe)) AS TotalImpuestos FROM dbo.vImportesDeImpuestos i JOIN dbo.DetallesDeFacturas d ON d.IdDetalleFactura=i.IdDetalleFactura WHERE i.Estatus<>''ELIMINADO'' AND d.Estatus<>''ELIMINADO'' GROUP BY d.IdFactura)
SELECT f.*,CONVERT(decimal(19,4),COALESCE(n.Subtotal,0)) AS Subtotal,
 CONVERT(decimal(19,4),COALESCE(i.TotalImpuestos,0)) AS TotalImpuestos,
 CONVERT(decimal(19,4),COALESCE(n.Subtotal,0)+COALESCE(i.TotalImpuestos,0)) AS Total
FROM dbo.Facturas f LEFT JOIN netos n ON n.IdFactura=f.IdFactura LEFT JOIN impuestos i ON i.IdFactura=f.IdFactura;';
 EXEC sys.sp_executesql N'CREATE OR ALTER VIEW dbo.vVentasFacturadas AS
SELECT v.*,b.IdVentaBoleto,p.IdVentaProducto,b.IdVuelo,b.IdPago,
 CASE WHEN b.IdVentaBoleto IS NOT NULL THEN ''BOLETOS'' WHEN p.IdVentaProducto IS NOT NULL THEN ''PRODUCTOS'' END AS TipoVenta,
 f.IdFactura,f.IdMoneda,m.CodigoISO3 AS Moneda,f.Subtotal,f.TotalImpuestos,f.Total
FROM dbo.Ventas v LEFT JOIN dbo.VentasDeBoletos b ON b.IdVenta=v.IdVenta
LEFT JOIN dbo.VentasDeProductos p ON p.IdVenta=v.IdVenta LEFT JOIN dbo.vTotalesDeFacturas f ON f.IdVenta=v.IdVenta LEFT JOIN dbo.Monedas m ON m.IdMoneda=f.IdMoneda;';
 EXEC sys.sp_executesql N'CREATE OR ALTER VIEW dbo.vBoletosConContexto AS
SELECT b.*,t.IdVuelo,v.IdVenta,v.IdCliente AS IdClienteComprador,f.IdFactura,f.IdMoneda,m.CodigoISO3 AS Moneda
FROM dbo.Boletos b JOIN dbo.TarifasDeVuelos t ON t.IdTarifaVuelo=b.IdTarifaVuelo
JOIN dbo.VentasDeBoletos vb ON vb.IdVentaBoleto=b.IdVentaBoleto JOIN dbo.Ventas v ON v.IdVenta=vb.IdVenta
LEFT JOIN dbo.Facturas f ON f.IdVenta=v.IdVenta LEFT JOIN dbo.Monedas m ON m.IdMoneda=f.IdMoneda;';
 EXEC sys.sp_executesql N'CREATE OR ALTER VIEW dbo.vCheckInsConContexto AS
SELECT c.*,b.IdVuelo,b.IdPasajero,i.NumeroIdentificacion,t.Nombre AS TipoIdentificacion FROM dbo.CheckIns c JOIN dbo.vBoletosConContexto b ON b.IdBoleto=c.IdBoleto JOIN dbo.IdentificacionesDePasajeros i ON i.IdIdentificacionPasajero=c.IdIdentificacionPasajero JOIN dbo.TiposDeIdentificaciones t ON t.IdTipoIdentificacion=i.IdTipoIdentificacion;';
 EXEC sys.sp_executesql N'CREATE OR ALTER VIEW dbo.vEquipajesConContexto AS
SELECT e.*,c.IdBoleto,b.IdPasajero,t.IdVuelo FROM dbo.Equipajes e JOIN dbo.CheckIns c ON c.IdCheckIn=e.IdCheckIn JOIN dbo.Boletos b ON b.IdBoleto=c.IdBoleto JOIN dbo.TarifasDeVuelos t ON t.IdTarifaVuelo=b.IdTarifaVuelo;';
 EXEC sys.sp_executesql N'CREATE OR ALTER VIEW dbo.vDocumentacionesConContexto AS
SELECT d.*,b.IdPasajero,t.IdVuelo FROM dbo.Documentaciones d JOIN dbo.Boletos b ON b.IdBoleto=d.IdBoleto JOIN dbo.TarifasDeVuelos t ON t.IdTarifaVuelo=b.IdTarifaVuelo;';
 EXEC sys.sp_executesql N'CREATE OR ALTER VIEW dbo.vReservasDeEstacionamientosConTotales AS
SELECT r.*,t.IdEstacionamiento,t.IdMoneda,CONVERT(decimal(19,4),ROUND(r.UnidadesCobradas*r.PrecioUnitarioPactado,m.Decimales)) AS Total
FROM dbo.ReservasDeEstacionamientos r JOIN dbo.TarifasDeEstacionamientos t ON t.IdTarifaEstacionamiento=r.IdTarifaEstacionamiento JOIN dbo.Monedas m ON m.IdMoneda=t.IdMoneda;';
 EXEC sys.sp_executesql N'CREATE OR ALTER VIEW dbo.vReservasDeTransportesConTotales AS
SELECT r.*,t.IdMoneda,CONVERT(decimal(19,4),ROUND(r.CantidadPasajeros*r.PrecioUnitarioPactado,m.Decimales)) AS Total
FROM dbo.ReservasDeTransportes r JOIN dbo.TarifasDeTransportes t ON t.IdTarifaTransporte=r.IdTarifaTransporte JOIN dbo.Monedas m ON m.IdMoneda=t.IdMoneda;';
 EXEC sys.sp_executesql N'CREATE OR ALTER VIEW dbo.vComisionesConImportes AS
SELECT c.*,f.IdMoneda,CONVERT(decimal(19,4),ROUND(c.BaseComision*c.PorcentajeAplicado/100,m.Decimales)) AS Importe FROM dbo.ComisionesDeAgencias c JOIN dbo.VentasDeBoletos v ON v.IdVentaBoleto=c.IdVentaBoleto JOIN dbo.Facturas f ON f.IdVenta=v.IdVenta JOIN dbo.Monedas m ON m.IdMoneda=f.IdMoneda;';
 EXEC sys.sp_executesql N'CREATE OR ALTER VIEW dbo.vComprasConTotales AS
SELECT c.*,CONVERT(decimal(19,4),COALESCE(d.Total,0)) AS Total
FROM dbo.ComprasDeProductos c OUTER APPLY (SELECT SUM(ROUND(d.Cantidad*d.CostoUnitario-d.Descuento,m.Decimales)) AS Total FROM dbo.DetallesDeComprasDeProductos d JOIN dbo.ComprasDeProductos cc ON cc.IdCompraProducto=d.IdCompraProducto JOIN dbo.Monedas m ON m.IdMoneda=cc.IdMoneda WHERE d.IdCompraProducto=c.IdCompraProducto AND d.Estatus<>''ELIMINADO'') d;';
 EXEC sys.sp_executesql N'CREATE OR ALTER VIEW dbo.vReservasDeAgenciasConTotales AS
SELECT a.*,CONVERT(decimal(19,4),CONVERT(decimal(19,4),COALESCE(v.Total,0))+CONVERT(decimal(19,4),COALESCE(e.Total,0))+CONVERT(decimal(19,4),COALESCE(t.Total,0))) AS Total
FROM dbo.ReservasDeAgencias a
OUTER APPLY (SELECT SUM(ROUND(d.Cantidad*d.PrecioUnitario,m.Decimales)) AS Total FROM dbo.DetallesDeReservas d JOIN dbo.ReservasDeAgencias aa ON aa.IdReservaAgencia=d.IdReservaAgencia JOIN dbo.Monedas m ON m.IdMoneda=aa.IdMoneda WHERE d.IdReservaAgencia=a.IdReservaAgencia AND d.Estatus<>''ELIMINADO'') v
OUTER APPLY (SELECT SUM(Total) AS Total FROM dbo.vReservasDeEstacionamientosConTotales d WHERE d.IdReservaAgencia=a.IdReservaAgencia AND d.Estatus<>''ELIMINADO'') e
OUTER APPLY (SELECT SUM(Total) AS Total FROM dbo.vReservasDeTransportesConTotales d WHERE d.IdReservaAgencia=a.IdReservaAgencia AND d.Estatus<>''ELIMINADO'') t;';
 EXEC sys.sp_executesql N'CREATE OR ALTER VIEW dbo.vNotasDeCreditosConTotales AS
SELECT n.*,fc.IdMoneda,CONVERT(decimal(19,4),COALESCE(a.Total,0)) AS Total
FROM dbo.NotasDeCreditos n JOIN dbo.Facturas fc ON fc.IdFactura=n.IdFactura
OUTER APPLY (
 SELECT SUM(ROUND(d.Cantidad*(f.SubtotalLinea+COALESCE(i.ImpuestosLinea,0))/NULLIF(f.Cantidad,0),m.Decimales)) AS Total
 FROM dbo.DetallesDeNotasDeCreditos d JOIN dbo.vImportesDeDetallesDeFacturas f ON f.IdDetalleFactura=d.IdDetalleFactura JOIN dbo.Facturas ff ON ff.IdFactura=f.IdFactura JOIN dbo.Monedas m ON m.IdMoneda=ff.IdMoneda
 OUTER APPLY (SELECT CONVERT(decimal(19,4),SUM(Importe)) AS ImpuestosLinea FROM dbo.vImportesDeImpuestos i WHERE i.IdDetalleFactura=f.IdDetalleFactura AND i.Estatus<>''ELIMINADO'') i
 WHERE d.IdNotaCredito=n.IdNotaCredito AND d.Estatus<>''ELIMINADO''
) a;';
 EXEC sys.sp_executesql N'CREATE OR ALTER VIEW dbo.vHorariosConCruce AS
SELECT h.*,CONVERT(bit,CASE WHEN HoraFin<HoraInicio THEN 1 ELSE 0 END) AS CruzaMedianoche FROM dbo.Horarios h;';
 EXEC sys.sp_executesql N'CREATE OR ALTER VIEW dbo.vAsientosConComponentes AS
SELECT a.*,
 TRY_CONVERT(smallint,LEFT(Numero,CASE WHEN PATINDEX(''%[^0-9]%'',Numero)>1 THEN PATINDEX(''%[^0-9]%'',Numero)-1 ELSE 0 END)) AS Fila,
 CASE WHEN PATINDEX(''%[^0-9]%'',Numero)>1 THEN SUBSTRING(Numero,PATINDEX(''%[^0-9]%'',Numero),10) END AS Letra
FROM dbo.Asientos a;';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Usuarios'') AND name=N''CK_Usuarios_ParesAuditoria'')
ALTER TABLE dbo.[Usuarios] ADD CONSTRAINT [CK_Usuarios_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Roles'') AND name=N''CK_Roles_ParesAuditoria'')
ALTER TABLE dbo.[Roles] ADD CONSTRAINT [CK_Roles_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Permisos'') AND name=N''CK_Permisos_ParesAuditoria'')
ALTER TABLE dbo.[Permisos] ADD CONSTRAINT [CK_Permisos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.BitacorasDeCambios'') AND name=N''CK_BitacorasDeCambios_ParesAuditoria'')
ALTER TABLE dbo.[BitacorasDeCambios] ADD CONSTRAINT [CK_BitacorasDeCambios_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Paises'') AND name=N''CK_Paises_ParesAuditoria'')
ALTER TABLE dbo.[Paises] ADD CONSTRAINT [CK_Paises_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Estados'') AND name=N''CK_Estados_ParesAuditoria'')
ALTER TABLE dbo.[Estados] ADD CONSTRAINT [CK_Estados_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Ciudades'') AND name=N''CK_Ciudades_ParesAuditoria'')
ALTER TABLE dbo.[Ciudades] ADD CONSTRAINT [CK_Ciudades_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Aeropuertos'') AND name=N''CK_Aeropuertos_ParesAuditoria'')
ALTER TABLE dbo.[Aeropuertos] ADD CONSTRAINT [CK_Aeropuertos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Terminales'') AND name=N''CK_Terminales_ParesAuditoria'')
ALTER TABLE dbo.[Terminales] ADD CONSTRAINT [CK_Terminales_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Salas'') AND name=N''CK_Salas_ParesAuditoria'')
ALTER TABLE dbo.[Salas] ADD CONSTRAINT [CK_Salas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Puertas'') AND name=N''CK_Puertas_ParesAuditoria'')
ALTER TABLE dbo.[Puertas] ADD CONSTRAINT [CK_Puertas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Pistas'') AND name=N''CK_Pistas_ParesAuditoria'')
ALTER TABLE dbo.[Pistas] ADD CONSTRAINT [CK_Pistas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.ZonasRestringidas'') AND name=N''CK_ZonasRestringidas_ParesAuditoria'')
ALTER TABLE dbo.[ZonasRestringidas] ADD CONSTRAINT [CK_ZonasRestringidas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.TiposDeAsientos'') AND name=N''CK_TiposDeAsientos_ParesAuditoria'')
ALTER TABLE dbo.[TiposDeAsientos] ADD CONSTRAINT [CK_TiposDeAsientos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.ClasesDeVuelos'') AND name=N''CK_ClasesDeVuelos_ParesAuditoria'')
ALTER TABLE dbo.[ClasesDeVuelos] ADD CONSTRAINT [CK_ClasesDeVuelos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.TiposDeEquipajes'') AND name=N''CK_TiposDeEquipajes_ParesAuditoria'')
ALTER TABLE dbo.[TiposDeEquipajes] ADD CONSTRAINT [CK_TiposDeEquipajes_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.TiposDeDocumentaciones'') AND name=N''CK_TiposDeDocumentaciones_ParesAuditoria'')
ALTER TABLE dbo.[TiposDeDocumentaciones] ADD CONSTRAINT [CK_TiposDeDocumentaciones_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.TiposDeCheckIns'') AND name=N''CK_TiposDeCheckIns_ParesAuditoria'')
ALTER TABLE dbo.[TiposDeCheckIns] ADD CONSTRAINT [CK_TiposDeCheckIns_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.TiposDePagos'') AND name=N''CK_TiposDePagos_ParesAuditoria'')
ALTER TABLE dbo.[TiposDePagos] ADD CONSTRAINT [CK_TiposDePagos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.TiposDeAseguradoras'') AND name=N''CK_TiposDeAseguradoras_ParesAuditoria'')
ALTER TABLE dbo.[TiposDeAseguradoras] ADD CONSTRAINT [CK_TiposDeAseguradoras_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.TiposDeEstacionamientos'') AND name=N''CK_TiposDeEstacionamientos_ParesAuditoria'')
ALTER TABLE dbo.[TiposDeEstacionamientos] ADD CONSTRAINT [CK_TiposDeEstacionamientos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.TiposDeTransportes'') AND name=N''CK_TiposDeTransportes_ParesAuditoria'')
ALTER TABLE dbo.[TiposDeTransportes] ADD CONSTRAINT [CK_TiposDeTransportes_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.TiposDeTiendas'') AND name=N''CK_TiposDeTiendas_ParesAuditoria'')
ALTER TABLE dbo.[TiposDeTiendas] ADD CONSTRAINT [CK_TiposDeTiendas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.TiposDeClientes'') AND name=N''CK_TiposDeClientes_ParesAuditoria'')
ALTER TABLE dbo.[TiposDeClientes] ADD CONSTRAINT [CK_TiposDeClientes_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.TiposDeProductos'') AND name=N''CK_TiposDeProductos_ParesAuditoria'')
ALTER TABLE dbo.[TiposDeProductos] ADD CONSTRAINT [CK_TiposDeProductos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.TiposDeProveedores'') AND name=N''CK_TiposDeProveedores_ParesAuditoria'')
ALTER TABLE dbo.[TiposDeProveedores] ADD CONSTRAINT [CK_TiposDeProveedores_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Aerolineas'') AND name=N''CK_Aerolineas_ParesAuditoria'')
ALTER TABLE dbo.[Aerolineas] ADD CONSTRAINT [CK_Aerolineas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.OperacionesDeAerolineasEnTerminales'') AND name=N''CK_OperacionesDeAerolineasEnTerminales_ParesAuditoria'')
ALTER TABLE dbo.[OperacionesDeAerolineasEnTerminales] ADD CONSTRAINT [CK_OperacionesDeAerolineasEnTerminales_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Aviones'') AND name=N''CK_Aviones_ParesAuditoria'')
ALTER TABLE dbo.[Aviones] ADD CONSTRAINT [CK_Aviones_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Asientos'') AND name=N''CK_Asientos_ParesAuditoria'')
ALTER TABLE dbo.[Asientos] ADD CONSTRAINT [CK_Asientos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Vuelos'') AND name=N''CK_Vuelos_ParesAuditoria'')
ALTER TABLE dbo.[Vuelos] ADD CONSTRAINT [CK_Vuelos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Escalas'') AND name=N''CK_Escalas_ParesAuditoria'')
ALTER TABLE dbo.[Escalas] ADD CONSTRAINT [CK_Escalas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.TarifasDeVuelos'') AND name=N''CK_TarifasDeVuelos_ParesAuditoria'')
ALTER TABLE dbo.[TarifasDeVuelos] ADD CONSTRAINT [CK_TarifasDeVuelos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.AsignacionesDePuertas'') AND name=N''CK_AsignacionesDePuertas_ParesAuditoria'')
ALTER TABLE dbo.[AsignacionesDePuertas] ADD CONSTRAINT [CK_AsignacionesDePuertas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.DatosFiscales'') AND name=N''CK_DatosFiscales_ParesAuditoria'')
ALTER TABLE dbo.[DatosFiscales] ADD CONSTRAINT [CK_DatosFiscales_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Pasajeros'') AND name=N''CK_Pasajeros_ParesAuditoria'')
ALTER TABLE dbo.[Pasajeros] ADD CONSTRAINT [CK_Pasajeros_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.MotivosDeViajes'') AND name=N''CK_MotivosDeViajes_ParesAuditoria'')
ALTER TABLE dbo.[MotivosDeViajes] ADD CONSTRAINT [CK_MotivosDeViajes_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Equipajes'') AND name=N''CK_Equipajes_ParesAuditoria'')
ALTER TABLE dbo.[Equipajes] ADD CONSTRAINT [CK_Equipajes_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Documentaciones'') AND name=N''CK_Documentaciones_ParesAuditoria'')
ALTER TABLE dbo.[Documentaciones] ADD CONSTRAINT [CK_Documentaciones_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Boletos'') AND name=N''CK_Boletos_ParesAuditoria'')
ALTER TABLE dbo.[Boletos] ADD CONSTRAINT [CK_Boletos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.CheckIns'') AND name=N''CK_CheckIns_ParesAuditoria'')
ALTER TABLE dbo.[CheckIns] ADD CONSTRAINT [CK_CheckIns_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.FiltrosDeSeguridad'') AND name=N''CK_FiltrosDeSeguridad_ParesAuditoria'')
ALTER TABLE dbo.[FiltrosDeSeguridad] ADD CONSTRAINT [CK_FiltrosDeSeguridad_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Migraciones'') AND name=N''CK_Migraciones_ParesAuditoria'')
ALTER TABLE dbo.[Migraciones] ADD CONSTRAINT [CK_Migraciones_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Aseguradoras'') AND name=N''CK_Aseguradoras_ParesAuditoria'')
ALTER TABLE dbo.[Aseguradoras] ADD CONSTRAINT [CK_Aseguradoras_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.PolizasDeSeguros'') AND name=N''CK_PolizasDeSeguros_ParesAuditoria'')
ALTER TABLE dbo.[PolizasDeSeguros] ADD CONSTRAINT [CK_PolizasDeSeguros_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Pagos'') AND name=N''CK_Pagos_ParesAuditoria'')
ALTER TABLE dbo.[Pagos] ADD CONSTRAINT [CK_Pagos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Facturas'') AND name=N''CK_Facturas_ParesAuditoria'')
ALTER TABLE dbo.[Facturas] ADD CONSTRAINT [CK_Facturas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.VentasDeBoletos'') AND name=N''CK_VentasDeBoletos_ParesAuditoria'')
ALTER TABLE dbo.[VentasDeBoletos] ADD CONSTRAINT [CK_VentasDeBoletos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Aduanas'') AND name=N''CK_Aduanas_ParesAuditoria'')
ALTER TABLE dbo.[Aduanas] ADD CONSTRAINT [CK_Aduanas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Estacionamientos'') AND name=N''CK_Estacionamientos_ParesAuditoria'')
ALTER TABLE dbo.[Estacionamientos] ADD CONSTRAINT [CK_Estacionamientos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.UsosDeEstacionamientos'') AND name=N''CK_UsosDeEstacionamientos_ParesAuditoria'')
ALTER TABLE dbo.[UsosDeEstacionamientos] ADD CONSTRAINT [CK_UsosDeEstacionamientos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.AbonosDeEstacionamientos'') AND name=N''CK_AbonosDeEstacionamientos_ParesAuditoria'')
ALTER TABLE dbo.[AbonosDeEstacionamientos] ADD CONSTRAINT [CK_AbonosDeEstacionamientos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.TarifasDeEstacionamientos'') AND name=N''CK_TarifasDeEstacionamientos_ParesAuditoria'')
ALTER TABLE dbo.[TarifasDeEstacionamientos] ADD CONSTRAINT [CK_TarifasDeEstacionamientos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.AccesosDeEstacionamientos'') AND name=N''CK_AccesosDeEstacionamientos_ParesAuditoria'')
ALTER TABLE dbo.[AccesosDeEstacionamientos] ADD CONSTRAINT [CK_AccesosDeEstacionamientos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.ConveniosDeEstacionamientos'') AND name=N''CK_ConveniosDeEstacionamientos_ParesAuditoria'')
ALTER TABLE dbo.[ConveniosDeEstacionamientos] ADD CONSTRAINT [CK_ConveniosDeEstacionamientos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Transportes'') AND name=N''CK_Transportes_ParesAuditoria'')
ALTER TABLE dbo.[Transportes] ADD CONSTRAINT [CK_Transportes_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Conductores'') AND name=N''CK_Conductores_ParesAuditoria'')
ALTER TABLE dbo.[Conductores] ADD CONSTRAINT [CK_Conductores_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.RutasDeTransportes'') AND name=N''CK_RutasDeTransportes_ParesAuditoria'')
ALTER TABLE dbo.[RutasDeTransportes] ADD CONSTRAINT [CK_RutasDeTransportes_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.ParadasDeTransportes'') AND name=N''CK_ParadasDeTransportes_ParesAuditoria'')
ALTER TABLE dbo.[ParadasDeTransportes] ADD CONSTRAINT [CK_ParadasDeTransportes_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.TarifasDeTransportes'') AND name=N''CK_TarifasDeTransportes_ParesAuditoria'')
ALTER TABLE dbo.[TarifasDeTransportes] ADD CONSTRAINT [CK_TarifasDeTransportes_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.ServiciosDeTransportes'') AND name=N''CK_ServiciosDeTransportes_ParesAuditoria'')
ALTER TABLE dbo.[ServiciosDeTransportes] ADD CONSTRAINT [CK_ServiciosDeTransportes_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.AutorizacionesDeTransportes'') AND name=N''CK_AutorizacionesDeTransportes_ParesAuditoria'')
ALTER TABLE dbo.[AutorizacionesDeTransportes] ADD CONSTRAINT [CK_AutorizacionesDeTransportes_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.AgenciasDeViajes'') AND name=N''CK_AgenciasDeViajes_ParesAuditoria'')
ALTER TABLE dbo.[AgenciasDeViajes] ADD CONSTRAINT [CK_AgenciasDeViajes_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Sucursales'') AND name=N''CK_Sucursales_ParesAuditoria'')
ALTER TABLE dbo.[Sucursales] ADD CONSTRAINT [CK_Sucursales_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.AgentesDeViajes'') AND name=N''CK_AgentesDeViajes_ParesAuditoria'')
ALTER TABLE dbo.[AgentesDeViajes] ADD CONSTRAINT [CK_AgentesDeViajes_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.PaquetesDeViajes'') AND name=N''CK_PaquetesDeViajes_ParesAuditoria'')
ALTER TABLE dbo.[PaquetesDeViajes] ADD CONSTRAINT [CK_PaquetesDeViajes_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.ReservasDeAgencias'') AND name=N''CK_ReservasDeAgencias_ParesAuditoria'')
ALTER TABLE dbo.[ReservasDeAgencias] ADD CONSTRAINT [CK_ReservasDeAgencias_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.DetallesDeReservas'') AND name=N''CK_DetallesDeReservas_ParesAuditoria'')
ALTER TABLE dbo.[DetallesDeReservas] ADD CONSTRAINT [CK_DetallesDeReservas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.ConveniosDeAgenciasConAerolineas'') AND name=N''CK_ConveniosDeAgenciasConAerolineas_ParesAuditoria'')
ALTER TABLE dbo.[ConveniosDeAgenciasConAerolineas] ADD CONSTRAINT [CK_ConveniosDeAgenciasConAerolineas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.ComisionesDeAgencias'') AND name=N''CK_ComisionesDeAgencias_ParesAuditoria'')
ALTER TABLE dbo.[ComisionesDeAgencias] ADD CONSTRAINT [CK_ComisionesDeAgencias_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.ConveniosDeTransportes'') AND name=N''CK_ConveniosDeTransportes_ParesAuditoria'')
ALTER TABLE dbo.[ConveniosDeTransportes] ADD CONSTRAINT [CK_ConveniosDeTransportes_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.ReservasDeTransportes'') AND name=N''CK_ReservasDeTransportes_ParesAuditoria'')
ALTER TABLE dbo.[ReservasDeTransportes] ADD CONSTRAINT [CK_ReservasDeTransportes_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.ReservasDeEstacionamientos'') AND name=N''CK_ReservasDeEstacionamientos_ParesAuditoria'')
ALTER TABLE dbo.[ReservasDeEstacionamientos] ADD CONSTRAINT [CK_ReservasDeEstacionamientos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Horarios'') AND name=N''CK_Horarios_ParesAuditoria'')
ALTER TABLE dbo.[Horarios] ADD CONSTRAINT [CK_Horarios_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Empleados'') AND name=N''CK_Empleados_ParesAuditoria'')
ALTER TABLE dbo.[Empleados] ADD CONSTRAINT [CK_Empleados_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Departamentos'') AND name=N''CK_Departamentos_ParesAuditoria'')
ALTER TABLE dbo.[Departamentos] ADD CONSTRAINT [CK_Departamentos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Puestos'') AND name=N''CK_Puestos_ParesAuditoria'')
ALTER TABLE dbo.[Puestos] ADD CONSTRAINT [CK_Puestos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.DepartamentosPuestos'') AND name=N''CK_DepartamentosPuestos_ParesAuditoria'')
ALTER TABLE dbo.[DepartamentosPuestos] ADD CONSTRAINT [CK_DepartamentosPuestos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.EmpleadosPuestos'') AND name=N''CK_EmpleadosPuestos_ParesAuditoria'')
ALTER TABLE dbo.[EmpleadosPuestos] ADD CONSTRAINT [CK_EmpleadosPuestos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.CredencialesDeEmpleados'') AND name=N''CK_CredencialesDeEmpleados_ParesAuditoria'')
ALTER TABLE dbo.[CredencialesDeEmpleados] ADD CONSTRAINT [CK_CredencialesDeEmpleados_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.RegistrosDeAccesos'') AND name=N''CK_RegistrosDeAccesos_ParesAuditoria'')
ALTER TABLE dbo.[RegistrosDeAccesos] ADD CONSTRAINT [CK_RegistrosDeAccesos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Tripulaciones'') AND name=N''CK_Tripulaciones_ParesAuditoria'')
ALTER TABLE dbo.[Tripulaciones] ADD CONSTRAINT [CK_Tripulaciones_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Tiendas'') AND name=N''CK_Tiendas_ParesAuditoria'')
ALTER TABLE dbo.[Tiendas] ADD CONSTRAINT [CK_Tiendas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Clientes'') AND name=N''CK_Clientes_ParesAuditoria'')
ALTER TABLE dbo.[Clientes] ADD CONSTRAINT [CK_Clientes_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Productos'') AND name=N''CK_Productos_ParesAuditoria'')
ALTER TABLE dbo.[Productos] ADD CONSTRAINT [CK_Productos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Proveedores'') AND name=N''CK_Proveedores_ParesAuditoria'')
ALTER TABLE dbo.[Proveedores] ADD CONSTRAINT [CK_Proveedores_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.ComprasDeProductos'') AND name=N''CK_ComprasDeProductos_ParesAuditoria'')
ALTER TABLE dbo.[ComprasDeProductos] ADD CONSTRAINT [CK_ComprasDeProductos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.DetallesDePedidos'') AND name=N''CK_DetallesDePedidos_ParesAuditoria'')
ALTER TABLE dbo.[DetallesDePedidos] ADD CONSTRAINT [CK_DetallesDePedidos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.DetallesDeComprasDeProductos'') AND name=N''CK_DetallesDeComprasDeProductos_ParesAuditoria'')
ALTER TABLE dbo.[DetallesDeComprasDeProductos] ADD CONSTRAINT [CK_DetallesDeComprasDeProductos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.VentasDeProductos'') AND name=N''CK_VentasDeProductos_ParesAuditoria'')
ALTER TABLE dbo.[VentasDeProductos] ADD CONSTRAINT [CK_VentasDeProductos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.DetallesDeVentasDeProductos'') AND name=N''CK_DetallesDeVentasDeProductos_ParesAuditoria'')
ALTER TABLE dbo.[DetallesDeVentasDeProductos] ADD CONSTRAINT [CK_DetallesDeVentasDeProductos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.DetallesDeFacturas'') AND name=N''CK_DetallesDeFacturas_ParesAuditoria'')
ALTER TABLE dbo.[DetallesDeFacturas] ADD CONSTRAINT [CK_DetallesDeFacturas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.NotasDeCreditos'') AND name=N''CK_NotasDeCreditos_ParesAuditoria'')
ALTER TABLE dbo.[NotasDeCreditos] ADD CONSTRAINT [CK_NotasDeCreditos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.DetallesDeNotasDeCreditos'') AND name=N''CK_DetallesDeNotasDeCreditos_ParesAuditoria'')
ALTER TABLE dbo.[DetallesDeNotasDeCreditos] ADD CONSTRAINT [CK_DetallesDeNotasDeCreditos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Impuestos'') AND name=N''CK_Impuestos_ParesAuditoria'')
ALTER TABLE dbo.[Impuestos] ADD CONSTRAINT [CK_Impuestos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.ImpuestosDeDetallesDeFacturas'') AND name=N''CK_ImpuestosDeDetallesDeFacturas_ParesAuditoria'')
ALTER TABLE dbo.[ImpuestosDeDetallesDeFacturas] ADD CONSTRAINT [CK_ImpuestosDeDetallesDeFacturas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.ContratosDeTelecomunicaciones'') AND name=N''CK_ContratosDeTelecomunicaciones_ParesAuditoria'')
ALTER TABLE dbo.[ContratosDeTelecomunicaciones] ADD CONSTRAINT [CK_ContratosDeTelecomunicaciones_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.LineasTelefonicas'') AND name=N''CK_LineasTelefonicas_ParesAuditoria'')
ALTER TABLE dbo.[LineasTelefonicas] ADD CONSTRAINT [CK_LineasTelefonicas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Telefonos'') AND name=N''CK_Telefonos_ParesAuditoria'')
ALTER TABLE dbo.[Telefonos] ADD CONSTRAINT [CK_Telefonos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Llamadas'') AND name=N''CK_Llamadas_ParesAuditoria'')
ALTER TABLE dbo.[Llamadas] ADD CONSTRAINT [CK_Llamadas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.RedesDeInternet'') AND name=N''CK_RedesDeInternet_ParesAuditoria'')
ALTER TABLE dbo.[RedesDeInternet] ADD CONSTRAINT [CK_RedesDeInternet_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.PuntosDeAcceso'') AND name=N''CK_PuntosDeAcceso_ParesAuditoria'')
ALTER TABLE dbo.[PuntosDeAcceso] ADD CONSTRAINT [CK_PuntosDeAcceso_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.PoliticasDeAccesos'') AND name=N''CK_PoliticasDeAccesos_ParesAuditoria'')
ALTER TABLE dbo.[PoliticasDeAccesos] ADD CONSTRAINT [CK_PoliticasDeAccesos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.SesionesDeInternet'') AND name=N''CK_SesionesDeInternet_ParesAuditoria'')
ALTER TABLE dbo.[SesionesDeInternet] ADD CONSTRAINT [CK_SesionesDeInternet_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.DefinicionesDePermisos'') AND name=N''CK_DefinicionesDePermisos_ParesAuditoria'')
ALTER TABLE dbo.[DefinicionesDePermisos] ADD CONSTRAINT [CK_DefinicionesDePermisos_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.DetallesDeCambios'') AND name=N''CK_DetallesDeCambios_ParesAuditoria'')
ALTER TABLE dbo.[DetallesDeCambios] ADD CONSTRAINT [CK_DetallesDeCambios_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Ventas'') AND name=N''CK_Ventas_ParesAuditoria'')
ALTER TABLE dbo.[Ventas] ADD CONSTRAINT [CK_Ventas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.DiasDeSemanas'') AND name=N''CK_DiasDeSemanas_ParesAuditoria'')
ALTER TABLE dbo.[DiasDeSemanas] ADD CONSTRAINT [CK_DiasDeSemanas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.HorariosDias'') AND name=N''CK_HorariosDias_ParesAuditoria'')
ALTER TABLE dbo.[HorariosDias] ADD CONSTRAINT [CK_HorariosDias_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.CodigosPostales'') AND name=N''CK_CodigosPostales_ParesAuditoria'')
ALTER TABLE dbo.[CodigosPostales] ADD CONSTRAINT [CK_CodigosPostales_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.Monedas'') AND name=N''CK_Monedas_ParesAuditoria'')
ALTER TABLE dbo.[Monedas] ADD CONSTRAINT [CK_Monedas_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.TiposDeIdentificaciones'') AND name=N''CK_TiposDeIdentificaciones_ParesAuditoria'')
ALTER TABLE dbo.[TiposDeIdentificaciones] ADD CONSTRAINT [CK_TiposDeIdentificaciones_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.IdentificacionesDePasajeros'') AND name=N''CK_IdentificacionesDePasajeros_ParesAuditoria'')
ALTER TABLE dbo.[IdentificacionesDePasajeros] ADD CONSTRAINT [CK_IdentificacionesDePasajeros_ParesAuditoria] CHECK (
 ((ModificadoPor IS NULL AND FechaModificacion IS NULL) OR (ModificadoPor IS NOT NULL AND FechaModificacion IS NOT NULL)) AND
 ((EliminadoPor IS NULL AND FechaEliminacion IS NULL) OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)) AND
 (Estatus<>''ELIMINADO'' OR (EliminadoPor IS NOT NULL AND FechaEliminacion IS NOT NULL)));';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.DetallesDeFacturas'') AND name=N''CK_DetallesDeFacturas_Descuento'')
ALTER TABLE dbo.[DetallesDeFacturas] ADD CONSTRAINT [CK_DetallesDeFacturas_Descuento] CHECK (Descuento <= Cantidad*PrecioUnitario);';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.DetallesDeVentasDeProductos'') AND name=N''CK_DetallesDeVentasDeProductos_Descuento'')
ALTER TABLE dbo.[DetallesDeVentasDeProductos] ADD CONSTRAINT [CK_DetallesDeVentasDeProductos_Descuento] CHECK (Descuento <= Cantidad*PrecioUnitario);';
 EXEC sys.sp_executesql N'IF NOT EXISTS(SELECT 1 FROM sys.check_constraints WHERE parent_object_id=OBJECT_ID(N''dbo.DetallesDeComprasDeProductos'') AND name=N''CK_DetallesDeComprasDeProductos_Descuento'')
ALTER TABLE dbo.[DetallesDeComprasDeProductos] ADD CONSTRAINT [CK_DetallesDeComprasDeProductos_Descuento] CHECK (Descuento <= Cantidad*CostoUnitario);';
 EXEC sys.sp_executesql N'-- Restringir escrituras de produccion a procedimientos/aplicacion que usen la misma transaccion.
-- Se serializan las comprobaciones entre tablas: enfoque didactico, no optimizado para alta concurrencia.
CREATE OR ALTER PROCEDURE dbo.ValidarIntegridadNormalizada @ExigirCierre bit=0
AS
BEGIN
 SET NOCOUNT ON;
 SET XACT_ABORT ON;
 IF @@TRANCOUNT=0 THROW 52000,''Ejecutar esta validacion dentro de una transaccion.'',1;
 DECLARE @Lock int;
 EXEC @Lock=sys.sp_getapplock @Resource=N''AEROPUERTO_INTEGRIDAD_NORMALIZADA'',@LockMode=''Exclusive'',@LockOwner=''Transaction'',@LockTimeout=10000;
 IF @Lock<0 THROW 52001,''No se pudo obtener el bloqueo de validacion; reintentar la transaccion.'',1;
 IF EXISTS(SELECT 1 FROM dbo.VentasDeBoletos b JOIN dbo.VentasDeProductos p ON p.IdVenta=b.IdVenta)
  THROW 52002,''Especializacion disjunta: una venta no puede pertenecer a ambos subtipos.'',1;
 IF EXISTS(SELECT 1 FROM dbo.Ventas v LEFT JOIN dbo.VentasDeBoletos b ON b.IdVenta=v.IdVenta LEFT JOIN dbo.VentasDeProductos p ON p.IdVenta=v.IdVenta LEFT JOIN dbo.Facturas f ON f.IdVenta=v.IdVenta
 WHERE v.EstadoVenta IN (''CONFIRMADA'',''ANULADA'') AND (f.IdFactura IS NULL OR (b.IdVentaBoleto IS NULL AND p.IdVentaProducto IS NULL)))
  THROW 52003,''Una venta confirmada/anulada debe conservar un subtipo y su factura.'',1;
 IF EXISTS(SELECT 1 FROM dbo.Ventas v JOIN dbo.Facturas f ON f.IdVenta=v.IdVenta WHERE v.EstadoVenta=''CONFIRMADA'' AND NOT EXISTS(SELECT 1 FROM dbo.DetallesDeFacturas d WHERE d.IdFactura=f.IdFactura AND d.Estatus<>''ELIMINADO''))
  THROW 52004,''Una factura de venta confirmada necesita al menos una linea.'',1;
 IF EXISTS(SELECT 1 FROM dbo.Ventas v JOIN dbo.VentasDeBoletos b ON b.IdVenta=v.IdVenta WHERE v.EstadoVenta=''CONFIRMADA'' AND NOT EXISTS(SELECT 1 FROM dbo.Boletos d WHERE d.IdVentaBoleto=b.IdVentaBoleto AND d.Estatus<>''ELIMINADO''))
  THROW 52005,''Una venta de boletos confirmada necesita al menos un boleto.'',1;
 IF EXISTS(SELECT 1 FROM dbo.Ventas v JOIN dbo.VentasDeProductos p ON p.IdVenta=v.IdVenta WHERE v.EstadoVenta=''CONFIRMADA'' AND NOT EXISTS(SELECT 1 FROM dbo.DetallesDeVentasDeProductos d WHERE d.IdVentaProducto=p.IdVentaProducto AND d.Estatus<>''ELIMINADO''))
  THROW 52006,''Una venta de productos confirmada necesita un detalle de venta.'',1;
 IF EXISTS(SELECT 1 FROM dbo.Boletos b JOIN dbo.VentasDeBoletos v ON v.IdVentaBoleto=b.IdVentaBoleto JOIN dbo.TarifasDeVuelos t ON t.IdTarifaVuelo=b.IdTarifaVuelo WHERE v.IdVuelo<>t.IdVuelo)
  THROW 52007,''La tarifa y la venta de un boleto deben corresponder al mismo vuelo.'',1;
 IF EXISTS(SELECT 1 FROM dbo.Boletos b JOIN dbo.TarifasDeVuelos t ON t.IdTarifaVuelo=b.IdTarifaVuelo JOIN dbo.Vuelos v ON v.IdVuelo=t.IdVuelo JOIN dbo.Asientos a ON a.IdAsiento=b.IdAsiento WHERE b.Estatus<>''ELIMINADO'' AND a.IdAvion<>v.IdAvion)
  THROW 52008,''El asiento no pertenece al avion del vuelo.'',1;
 IF EXISTS(SELECT t.IdVuelo,b.IdAsiento FROM dbo.Boletos b JOIN dbo.TarifasDeVuelos t ON t.IdTarifaVuelo=b.IdTarifaVuelo WHERE b.Estatus<>''ELIMINADO'' AND b.IdAsiento IS NOT NULL GROUP BY t.IdVuelo,b.IdAsiento HAVING COUNT(*)>1)
  THROW 52009,''No se puede asignar el mismo asiento dos veces en un vuelo.'',1;
 IF EXISTS(SELECT 1 FROM dbo.CheckIns c JOIN dbo.Boletos b ON b.IdBoleto=c.IdBoleto WHERE c.Estatus<>''ELIMINADO'' AND (b.IdAsiento IS NULL OR b.Estatus=''ELIMINADO''))
  THROW 52010,''Un check-in activo necesita un boleto activo con asiento asignado.'',1;
 IF EXISTS(SELECT 1 FROM dbo.VentasDeBoletos vb JOIN dbo.Ventas v ON v.IdVenta=vb.IdVenta JOIN dbo.Facturas f ON f.IdVenta=v.IdVenta JOIN dbo.Pagos p ON p.IdPago=vb.IdPago WHERE f.IdMoneda<>p.IdMoneda)
  THROW 52011,''La moneda de la factura debe coincidir con la del pago.'',1;
 IF EXISTS(SELECT 1 FROM dbo.Boletos b JOIN dbo.TarifasDeVuelos t ON t.IdTarifaVuelo=b.IdTarifaVuelo JOIN dbo.VentasDeBoletos vb ON vb.IdVentaBoleto=b.IdVentaBoleto JOIN dbo.Facturas f ON f.IdVenta=vb.IdVenta WHERE f.IdMoneda<>t.IdMoneda)
  THROW 52012,''La moneda de la tarifa debe coincidir con la factura.'',1;
 IF EXISTS(SELECT 1 FROM dbo.ReservasDeTransportes r JOIN dbo.ServiciosDeTransportes s ON s.IdServicioTransporte=r.IdServicioTransporte JOIN dbo.TarifasDeTransportes t ON t.IdTarifaTransporte=r.IdTarifaTransporte WHERE s.IdRutaTransporte<>t.IdRutaTransporte)
  THROW 52013,''Servicio y tarifa de transporte pertenecen a rutas diferentes.'',1;
 IF EXISTS(SELECT 1 FROM dbo.SesionesDeInternet s JOIN dbo.PuntosDeAcceso p ON p.IdPuntoAcceso=s.IdPuntoAcceso JOIN dbo.PoliticasDeAccesos a ON a.IdPoliticaAcceso=s.IdPoliticaAcceso WHERE p.IdRedInternet<>a.IdRedInternet)
  THROW 52014,''Punto de acceso y politica deben pertenecer a la misma red.'',1;
 IF EXISTS(SELECT 1 FROM dbo.AsignacionesDePuertas a JOIN dbo.Puertas p ON p.IdPuerta=a.IdPuerta JOIN dbo.Salas s ON s.IdSala=p.IdSala JOIN dbo.Terminales t ON t.IdTerminal=s.IdTerminal JOIN dbo.Vuelos v ON v.IdVuelo=a.IdVuelo WHERE t.IdAeropuerto<>v.IdAeropuertoOrigen)
  THROW 52015,''La puerta asignada debe estar en el aeropuerto de origen.'',1;
 IF EXISTS(SELECT 1 FROM dbo.AsignacionesDePuertas a JOIN dbo.AsignacionesDePuertas b ON a.IdVuelo=b.IdVuelo AND a.IdAsignacionPuerta<b.IdAsignacionPuerta WHERE a.Estatus<>''ELIMINADO'' AND b.Estatus<>''ELIMINADO'' AND a.FechaHoraInicio<COALESCE(b.FechaHoraFin,CONVERT(datetime2,''9999-12-31T23:59:59'',126)) AND b.FechaHoraInicio<COALESCE(a.FechaHoraFin,CONVERT(datetime2,''9999-12-31T23:59:59'',126)))
  THROW 52016,''Las asignaciones de puerta de un vuelo no pueden solaparse.'',1;
 IF EXISTS(SELECT 1 FROM dbo.DetallesDeNotasDeCreditos d JOIN dbo.NotasDeCreditos n ON n.IdNotaCredito=d.IdNotaCredito JOIN dbo.DetallesDeFacturas f ON f.IdDetalleFactura=d.IdDetalleFactura WHERE n.IdFactura<>f.IdFactura)
  THROW 52017,''El detalle acreditado debe pertenecer a la factura de la nota.'',1;
 IF EXISTS(SELECT d.IdDetalleFactura FROM dbo.DetallesDeNotasDeCreditos d JOIN dbo.NotasDeCreditos n ON n.IdNotaCredito=d.IdNotaCredito JOIN dbo.DetallesDeFacturas f ON f.IdDetalleFactura=d.IdDetalleFactura WHERE d.Estatus<>''ELIMINADO'' AND n.Estatus<>''ELIMINADO'' GROUP BY d.IdDetalleFactura,f.Cantidad HAVING SUM(d.Cantidad)>f.Cantidad)
  THROW 52018,''La cantidad acreditada acumulada excede la original.'',1;
 IF EXISTS(SELECT 1 FROM dbo.ReservasDeAgencias a JOIN dbo.ReservasDeTransportes r ON r.IdReservaAgencia=a.IdReservaAgencia JOIN dbo.TarifasDeTransportes t ON t.IdTarifaTransporte=r.IdTarifaTransporte WHERE a.IdMoneda<>t.IdMoneda)
  THROW 52021,''La reserva de agencia y sus componentes deben usar la misma moneda; falta conversion explicita.'',1;
 IF EXISTS(SELECT 1 FROM dbo.ReservasDeAgencias a JOIN dbo.ReservasDeEstacionamientos r ON r.IdReservaAgencia=a.IdReservaAgencia JOIN dbo.TarifasDeEstacionamientos t ON t.IdTarifaEstacionamiento=r.IdTarifaEstacionamiento WHERE a.IdMoneda<>t.IdMoneda)
  THROW 52022,''La reserva de agencia y su estacionamiento deben usar la misma moneda; falta conversion explicita.'',1;
 IF EXISTS(SELECT 1 FROM dbo.CheckIns c JOIN dbo.Boletos b ON b.IdBoleto=c.IdBoleto JOIN dbo.IdentificacionesDePasajeros i ON i.IdIdentificacionPasajero=c.IdIdentificacionPasajero WHERE b.IdPasajero<>i.IdPasajero)
  THROW 52040,''La identificacion presentada debe pertenecer al pasajero del boleto.'',1;
 IF EXISTS(SELECT 1 FROM dbo.CheckIns c JOIN dbo.IdentificacionesDePasajeros i ON i.IdIdentificacionPasajero=c.IdIdentificacionPasajero WHERE (i.FechaVencimiento IS NOT NULL AND i.FechaVencimiento<CONVERT(date,c.FechaHoraCheckIn)) OR (i.FechaExpedicion IS NOT NULL AND i.FechaExpedicion>CONVERT(date,c.FechaHoraCheckIn)))
  THROW 52041,''La identificacion no esta vigente en la fecha del check-in.'',1;
 IF @ExigirCierre=1
 BEGIN
  IF EXISTS(SELECT 1 FROM dbo.Ventas WHERE EstadoVenta=''BORRADOR'' AND Estatus<>''ELIMINADO'')
   THROW 52019,''Quedan ventas en borrador: completar o anular antes de la entrega.'',1;
  IF EXISTS(SELECT 1 FROM dbo.Empleados e WHERE e.Estatus=''ACTIVO'' AND NOT EXISTS(SELECT 1 FROM dbo.CredencialesDeEmpleados c WHERE c.IdEmpleado=e.IdEmpleado AND c.Estatus=''ACTIVO''))
   THROW 52020,''Cada empleado activo debe tener su credencial propia.'',1;
 END;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_Ventas]
ON dbo.[Ventas] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_VentasDeBoletos]
ON dbo.[VentasDeBoletos] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_VentasDeProductos]
ON dbo.[VentasDeProductos] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_Facturas]
ON dbo.[Facturas] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_DetallesDeFacturas]
ON dbo.[DetallesDeFacturas] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_DetallesDeVentasDeProductos]
ON dbo.[DetallesDeVentasDeProductos] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_Boletos]
ON dbo.[Boletos] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_TarifasDeVuelos]
ON dbo.[TarifasDeVuelos] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_Vuelos]
ON dbo.[Vuelos] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_Asientos]
ON dbo.[Asientos] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_CheckIns]
ON dbo.[CheckIns] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_Pagos]
ON dbo.[Pagos] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_ReservasDeTransportes]
ON dbo.[ReservasDeTransportes] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_ServiciosDeTransportes]
ON dbo.[ServiciosDeTransportes] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_TarifasDeTransportes]
ON dbo.[TarifasDeTransportes] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_SesionesDeInternet]
ON dbo.[SesionesDeInternet] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_PuntosDeAcceso]
ON dbo.[PuntosDeAcceso] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_PoliticasDeAccesos]
ON dbo.[PoliticasDeAccesos] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_AsignacionesDePuertas]
ON dbo.[AsignacionesDePuertas] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_Puertas]
ON dbo.[Puertas] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_Salas]
ON dbo.[Salas] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_Terminales]
ON dbo.[Terminales] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_DetallesDeNotasDeCreditos]
ON dbo.[DetallesDeNotasDeCreditos] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_NotasDeCreditos]
ON dbo.[NotasDeCreditos] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_ReservasDeAgencias]
ON dbo.[ReservasDeAgencias] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_ReservasDeEstacionamientos]
ON dbo.[ReservasDeEstacionamientos] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_TarifasDeEstacionamientos]
ON dbo.[TarifasDeEstacionamientos] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.[TR_NF_IdentificacionesDePasajeros]
ON dbo.[IdentificacionesDePasajeros] AFTER INSERT, UPDATE, DELETE AS
BEGIN
 SET NOCOUNT ON;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=0;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.TR_NF_MonedasInmutables ON dbo.Monedas AFTER UPDATE AS
BEGIN
 SET NOCOUNT ON;
 IF EXISTS(SELECT 1 FROM inserted i JOIN deleted d ON d.IdMoneda=i.IdMoneda WHERE i.CodigoISO3<>d.CodigoISO3 OR i.Decimales<>d.Decimales)
  THROW 52023,''Codigo y precision monetaria son inmutables. Crear otro registro si corresponde.'',1;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.TR_NF_FacturasMonedaHistorica ON dbo.Facturas AFTER UPDATE AS
BEGIN
 SET NOCOUNT ON;
 IF EXISTS(SELECT 1 FROM inserted i JOIN deleted d ON d.IdFactura=i.IdFactura JOIN dbo.Ventas v ON v.IdVenta=i.IdVenta WHERE i.IdMoneda<>d.IdMoneda AND v.EstadoVenta IN (''CONFIRMADA'',''ANULADA''))
  THROW 52024,''No cambiar la moneda de una factura confirmada o anulada.'',1;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.TR_NF_TarifasEstMoneda ON dbo.TarifasDeEstacionamientos AFTER UPDATE AS
BEGIN
 SET NOCOUNT ON;
 IF EXISTS(SELECT 1 FROM inserted i JOIN deleted d ON d.IdTarifaEstacionamiento=i.IdTarifaEstacionamiento WHERE i.IdMoneda<>d.IdMoneda AND EXISTS(SELECT 1 FROM dbo.ReservasDeEstacionamientos r WHERE r.IdTarifaEstacionamiento=i.IdTarifaEstacionamiento))
  THROW 52025,''La tarifa usada por reservas conserva su moneda; crear una nueva tarifa.'',1;
END;';
 EXEC sys.sp_executesql N'CREATE OR ALTER TRIGGER dbo.TR_NF_TarifasTransMoneda ON dbo.TarifasDeTransportes AFTER UPDATE AS
BEGIN
 SET NOCOUNT ON;
 IF EXISTS(SELECT 1 FROM inserted i JOIN deleted d ON d.IdTarifaTransporte=i.IdTarifaTransporte WHERE i.IdMoneda<>d.IdMoneda AND EXISTS(SELECT 1 FROM dbo.ReservasDeTransportes r WHERE r.IdTarifaTransporte=i.IdTarifaTransporte))
  THROW 52026,''La tarifa usada por reservas conserva su moneda; crear una nueva tarifa.'',1;
END;';
 EXEC sys.sp_executesql N'-- Registro explicito de auditoria. La aplicacion debe llamarlo en la MISMA transaccion de la accion.
-- JSON se admite solo como transporte temporal y se descompone en escalares, no se almacena como instantanea.
CREATE OR ALTER PROCEDURE dbo.RegistrarCambioNormalizado
 @UsuarioAccion int,@Tabla varchar(128),@IdRegistro int,@Accion varchar(10),
 @Antes nvarchar(max)=NULL,@Despues nvarchar(max)=NULL,@Motivo varchar(300)=NULL,
 @FechaAccion datetime2=NULL,@RegistradoPor int=NULL,@DevolverId bit=1
AS
BEGIN
 SET NOCOUNT ON;
 SET XACT_ABORT ON;
 IF @@TRANCOUNT=0 THROW 52030,''La auditoria y la accion deben compartir una transaccion.'',1;
 IF @Accion NOT IN (''CREA'',''MODIFICA'',''ELIMINA'') THROW 52031,''Accion de auditoria no valida.'',1;
 IF @Tabla IN (''BitacorasDeCambios'',''DetallesDeCambios'') THROW 52032,''No auditar la bitacora recursivamente.'',1;
 IF @Antes IS NOT NULL AND ISJSON(@Antes)<>1 THROW 52033,''Valores anteriores: JSON no valido.'',1;
 IF @Despues IS NOT NULL AND ISJSON(@Despues)<>1 THROW 52034,''Valores nuevos: JSON no valido.'',1;
 IF @Antes IS NOT NULL AND LEFT(LTRIM(REPLACE(REPLACE(REPLACE(@Antes,CHAR(9),''''),CHAR(10),''''),CHAR(13),'''')),1)<>''{'' THROW 52037,''Valores anteriores debe ser un objeto, no un arreglo.'',1;
 IF @Despues IS NOT NULL AND LEFT(LTRIM(REPLACE(REPLACE(REPLACE(@Despues,CHAR(9),''''),CHAR(10),''''),CHAR(13),'''')),1)<>''{'' THROW 52038,''Valores nuevos debe ser un objeto, no un arreglo.'',1;
 IF EXISTS(SELECT 1 FROM OPENJSON(COALESCE(@Antes,N''{}'')) WHERE type IN (4,5)) OR EXISTS(SELECT 1 FROM OPENJSON(COALESCE(@Despues,N''{}'')) WHERE type IN (4,5))
  THROW 52035,''Enviar un objeto plano con un valor escalar por atributo.'',1;
 IF EXISTS(SELECT [key] FROM OPENJSON(COALESCE(@Antes,N''{}'')) GROUP BY [key] HAVING COUNT(*)>1) OR EXISTS(SELECT [key] FROM OPENJSON(COALESCE(@Despues,N''{}'')) GROUP BY [key] HAVING COUNT(*)>1)
  THROW 52036,''Hay nombres de columnas duplicados en la instantanea.'',1;
 DECLARE @Ahora datetime2=SYSUTCDATETIME(),@Id int;
 SET @RegistradoPor=COALESCE(@RegistradoPor,@UsuarioAccion);
 INSERT dbo.BitacorasDeCambios(UsuarioAccion,TablaAfectada,IdRegistroAfectado,Accion,FechaHoraAccion,Motivo,CreadoPor,FechaCreacion,Estatus)
 VALUES(@UsuarioAccion,@Tabla,@IdRegistro,@Accion,COALESCE(@FechaAccion,@Ahora),@Motivo,@RegistradoPor,@Ahora,''ACTIVO'');
 SET @Id=CONVERT(int,SCOPE_IDENTITY());
 INSERT dbo.DetallesDeCambios(IdCambio,NombreColumna,ValorAnterior,ValorNuevo,CreadoPor,FechaCreacion,Estatus)
 SELECT @Id,COALESCE(a.[key],d.[key]),a.value,d.value,@RegistradoPor,SYSUTCDATETIME(),''ACTIVO''
 FROM OPENJSON(COALESCE(@Antes,N''{}'')) a FULL OUTER JOIN OPENJSON(COALESCE(@Despues,N''{}'')) d ON a.[key]=d.[key]
 WHERE @Accion IN (''CREA'',''ELIMINA'') OR a.[key] IS NULL OR d.[key] IS NULL OR a.type<>d.type OR (a.value IS NULL AND d.value IS NOT NULL) OR (a.value IS NOT NULL AND d.value IS NULL) OR a.value COLLATE Latin1_General_100_BIN2<>d.value COLLATE Latin1_General_100_BIN2;
 IF @DevolverId=1 SELECT @Id AS IdCambio;
END;';
 EXEC sys.sp_executesql N'-- Para confirmar una venta, insertar primero sus datos y luego cambiar EstadoVenta en la misma transaccion.
-- Al cerrar el conjunto de datos:
-- BEGIN TRANSACTION;
-- EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=1;
-- COMMIT TRANSACTION;';
 COMMIT TRANSACTION;
 PRINT 'Complemento instalado: vistas, integridad y registro explicito de auditoria.';
END TRY
BEGIN CATCH
 IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
 THROW;
END CATCH;
