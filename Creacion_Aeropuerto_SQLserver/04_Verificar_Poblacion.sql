USE [Aeropuerto];
SET NOCOUNT ON;
BEGIN TRY
 BEGIN TRANSACTION;
 EXEC dbo.ValidarIntegridadNormalizada @ExigirCierre=1;
 COMMIT TRANSACTION;
END TRY
BEGIN CATCH
 IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
 THROW;
END CATCH;
SELECT (SELECT COUNT(*) FROM (SELECT b.IdPasajero,t.IdVuelo FROM Boletos b JOIN TarifasDeVuelos t ON t.IdTarifaVuelo=b.IdTarifaVuelo WHERE b.Estatus<>'ELIMINADO' GROUP BY b.IdPasajero,t.IdVuelo HAVING COUNT(*)>1) AS errores) AS [Boleto_duplicado_pasajero_vuelo];
SELECT (SELECT COUNT(*) FROM CheckIns c JOIN Boletos b ON b.IdBoleto=c.IdBoleto JOIN IdentificacionesDePasajeros i ON i.IdIdentificacionPasajero=c.IdIdentificacionPasajero WHERE b.IdPasajero<>i.IdPasajero) AS [Identificacion_ajena];
SELECT (SELECT COUNT(*) FROM CheckIns c JOIN Boletos b ON b.IdBoleto=c.IdBoleto JOIN TarifasDeVuelos t ON t.IdTarifaVuelo=b.IdTarifaVuelo JOIN Vuelos v ON v.IdVuelo=t.IdVuelo WHERE c.FechaHoraCheckIn>=v.SalidaProgramada) AS [CheckIn_posterior_salida];
SELECT (SELECT COUNT(*) FROM CheckIns c JOIN Boletos b ON b.IdBoleto=c.IdBoleto WHERE c.FechaHoraCheckIn<b.FechaEmision) AS [CheckIn_anterior_emision];
SELECT (SELECT COUNT(*) FROM Equipajes e LEFT JOIN CheckIns c ON c.IdCheckIn=e.IdCheckIn WHERE c.IdCheckIn IS NULL) AS [Equipo_sin_checkin];
SELECT (SELECT COUNT(*) FROM Documentaciones d LEFT JOIN Boletos b ON b.IdBoleto=d.IdBoleto WHERE b.IdBoleto IS NULL) AS [Documentacion_sin_boleto];
SELECT (SELECT COUNT(*) FROM AsignacionesDePuertas a JOIN Puertas p ON p.IdPuerta=a.IdPuerta JOIN Salas s ON s.IdSala=p.IdSala JOIN Terminales te ON te.IdTerminal=s.IdTerminal JOIN Vuelos v ON v.IdVuelo=a.IdVuelo WHERE te.IdAeropuerto<>v.IdAeropuertoOrigen) AS [Puertas_aeropuerto_origen];
SELECT (SELECT COUNT(*) FROM ComprasDeProductos c WHERE abs((SELECT sum(ImporteAsignado) FROM DetallesDePedidos p WHERE p.IdCompraProducto=c.IdCompraProducto)-(SELECT sum(Cantidad*CostoUnitario-Descuento) FROM DetallesDeComprasDeProductos d WHERE d.IdCompraProducto=c.IdCompraProducto))>0.0001) AS [Compras_reparto];
SELECT (SELECT COUNT(*) FROM Empleados e WHERE (SELECT COUNT(*) FROM CredencialesDeEmpleados c WHERE c.IdEmpleado=e.IdEmpleado)<>1) AS [Credencial_por_empleado];
SELECT (SELECT COUNT(*) FROM RegistrosDeAccesos r JOIN CredencialesDeEmpleados c ON c.IdCredencialEmpleado=r.IdCredencialEmpleado JOIN Empleados e ON e.IdEmpleado=c.IdEmpleado JOIN ZonasRestringidas z ON z.IdZonaRestringida=r.IdZonaRestringida WHERE e.IdAeropuerto<>z.IdAeropuerto) AS [Acceso_aeropuerto_empleado];
SELECT (SELECT COUNT(*) FROM SesionesDeInternet s JOIN PuntosDeAcceso p ON p.IdPuntoAcceso=s.IdPuntoAcceso JOIN PoliticasDeAccesos a ON a.IdPoliticaAcceso=s.IdPoliticaAcceso WHERE p.IdRedInternet<>a.IdRedInternet) AS [Internet_politica_red];

DBCC CHECKCONSTRAINTS WITH ALL_CONSTRAINTS;
-- Contexto geografico de los aeropuertos y sus operaciones.
SELECT p.Nombre AS Pais,a.CodigoIATA,a.CodigoICAO,a.Nombre AS Aeropuerto FROM dbo.Aeropuertos a JOIN dbo.Ciudades c ON c.IdCiudad=a.IdCiudad JOIN dbo.Estados e ON e.IdEstado=c.IdEstado JOIN dbo.Paises p ON p.IdPais=e.IdPais ORDER BY p.Nombre,a.CodigoIATA;
-- Cada moneda conserva su propio total.
SELECT m.CodigoISO3,COUNT(*) AS Facturas,SUM(f.Total) AS ImporteEnEsaMoneda FROM dbo.vTotalesDeFacturas f JOIN dbo.Monedas m ON m.IdMoneda=f.IdMoneda GROUP BY m.CodigoISO3;
-- Equipaje PERSONAL: el pasajero y el vuelo proceden de su check-in.
SELECT TOP(20) e.IdEquipaje,e.Etiqueta,t.Nombre AS TipoPersonal,e.IdCheckIn,c.IdBoleto,b.IdPasajero,f.IdVuelo FROM dbo.Equipajes e JOIN dbo.TiposDeEquipajes t ON t.IdTipoEquipaje=e.IdTipoEquipaje JOIN dbo.CheckIns c ON c.IdCheckIn=e.IdCheckIn JOIN dbo.Boletos b ON b.IdBoleto=c.IdBoleto JOIN dbo.TarifasDeVuelos f ON f.IdTarifaVuelo=b.IdTarifaVuelo;
-- Documentaciones ESPECIALES: mascotas, instrumentos y paquetes; no son identificaciones.
SELECT TOP(20) d.CodigoDocumentacion,t.Nombre AS TipoEspecial,d.Descripcion,d.IdBoleto,b.IdPasajero,f.IdVuelo FROM dbo.Documentaciones d JOIN dbo.TiposDeDocumentaciones t ON t.IdTipoDocumentacion=d.IdTipoDocumentacion JOIN dbo.Boletos b ON b.IdBoleto=d.IdBoleto JOIN dbo.TarifasDeVuelos f ON f.IdTarifaVuelo=b.IdTarifaVuelo;
-- Identificacion presentada durante el check-in.
SELECT TOP(20) c.IdCheckIn,c.IdBoleto,i.NumeroIdentificacion,t.Nombre AS TipoIdentificacion,c.IdentidadVerificada FROM dbo.CheckIns c JOIN dbo.IdentificacionesDePasajeros i ON i.IdIdentificacionPasajero=c.IdIdentificacionPasajero JOIN dbo.TiposDeIdentificaciones t ON t.IdTipoIdentificacion=i.IdTipoIdentificacion;
SELECT Accion,COUNT(*) AS Eventos FROM dbo.BitacorasDeCambios GROUP BY Accion;
SELECT TOP(20) b.TablaAfectada,b.IdRegistroAfectado,b.Accion,b.UsuarioAccion,b.FechaHoraAccion,d.NombreColumna,d.ValorAnterior,d.ValorNuevo FROM dbo.BitacorasDeCambios b JOIN dbo.DetallesDeCambios d ON d.IdCambio=b.IdCambio ORDER BY b.IdCambio DESC,d.IdDetalleCambio;
