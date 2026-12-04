DO $$
import pyodbc

cadena = (
    "DRIVER={ODBC Driver 18 for SQL Server};"
    r"SERVER=lpc:Lore\SQLEXPRESS;"
    "DATABASE=Aeropuerto;"
    "Trusted_Connection=yes;"
    "Encrypt=yes;"
    "TrustServerCertificate=yes;"
)

conexion = pyodbc.connect(
    cadena,
    timeout=10,
    autocommit=True
)

try:
    cursor = conexion.cursor()

    cursor.execute("SELECT DB_NAME(), SUSER_SNAME()")
    base, usuario = cursor.fetchone()

    plpy.notice("Base conectada: " + str(base))
    plpy.notice("Cuenta utilizada: " + str(usuario))

    cursor.execute("""
        SELECT COUNT(*)
        FROM sys.tables
        WHERE schema_id = SCHEMA_ID('dbo')
          AND is_ms_shipped = 0
    """)

    cantidad = cursor.fetchone()[0]
    plpy.notice("Tablas visibles: " + str(cantidad))

finally:
    conexion.close()
$$ LANGUAGE plpython3u;

-- Ejecutar en pgAdmin, en la MISMA base PostgreSQL donde funciono la conexion.
-- No crea/copía las 113 tablas. No ejecuta cambios de datos al instalarse.
BEGIN;
CREATE EXTENSION IF NOT EXISTS plpython3u;
CREATE SCHEMA IF NOT EXISTS puente_aeropuerto;
REVOKE ALL ON SCHEMA puente_aeropuerto FROM PUBLIC;
CREATE OR REPLACE FUNCTION puente_aeropuerto.leer(p_tabla text,p_id integer DEFAULT NULL,p_limite integer DEFAULT 100,p_desde_id integer DEFAULT 0) RETURNS jsonb LANGUAGE plpython3u VOLATILE SECURITY INVOKER AS $py$
import pyodbc
cadena = (
    "DRIVER={ODBC Driver 18 for SQL Server};"
    r"SERVER=lpc:Lore\SQLEXPRESS;"
    "DATABASE=Aeropuerto;Trusted_Connection=yes;"
    "Encrypt=yes;TrustServerCertificate=yes;"
)
if p_tabla is None or not 1 <= p_limite <= 1000 or p_desde_id < 0:
    plpy.error("Indica tabla, limite entre 1 y 1000 e ID inicial no negativo.")
conexion = pyodbc.connect(cadena, timeout=10, autocommit=True)
try:
    cursor = conexion.cursor()
    cursor.timeout = 30
    cursor.execute("EXEC dbo.PuenteAeropuertoLeer @Tabla=?,@IdRegistro=?,@Limite=?,@DesdeId=?",
                   p_tabla, p_id, p_limite, p_desde_id)
    while cursor.description is None:
        if not cursor.nextset():
            plpy.error("SQL Server no devolvio el resultado esperado.")
    fila = cursor.fetchone()
    if fila is None:
        plpy.error("No se recibio el JSON de lectura.")
    return fila[0]
finally:
    conexion.close()
$py$;
CREATE OR REPLACE FUNCTION puente_aeropuerto.escribir(p_tabla text,p_accion text,p_usuario integer,p_datos jsonb DEFAULT '{}'::jsonb,p_id integer DEFAULT NULL,p_motivo text DEFAULT NULL) RETURNS jsonb LANGUAGE plpython3u VOLATILE SECURITY INVOKER AS $py$
import pyodbc
cadena = (
    "DRIVER={ODBC Driver 18 for SQL Server};"
    r"SERVER=lpc:Lore\SQLEXPRESS;"
    "DATABASE=Aeropuerto;Trusted_Connection=yes;"
    "Encrypt=yes;TrustServerCertificate=yes;"
)
import json
if p_tabla is None or p_accion not in ("CREA", "MODIFICA", "ELIMINA"):
    plpy.error("Indica la tabla y una accion: CREA, MODIFICA o ELIMINA.")
if p_usuario is None or p_usuario < 1:
    plpy.error("Indica el ID real de un usuario ACTIVO de Aeropuerto.")
if p_motivo is not None and len(p_motivo) > 300:
    plpy.error("El motivo admite como maximo 300 caracteres.")
if p_datos is None:
    plpy.error("Datos debe ser un objeto JSON, usa {} cuando corresponda.")
datos = p_datos if isinstance(p_datos, str) else json.dumps(p_datos)
if not isinstance(json.loads(datos), dict):
    plpy.error("Datos debe ser un objeto JSON.")
conexion = pyodbc.connect(cadena, timeout=10, autocommit=True)
try:
    cursor = conexion.cursor()
    cursor.timeout = 60
    cursor.execute("EXEC dbo.PuenteAeropuertoEscribir @Tabla=?,@Accion=?,@IdUsuario=?,@Datos=?,@IdRegistro=?,@Motivo=?",
                   p_tabla, p_accion, p_usuario, datos, p_id, p_motivo)
    while cursor.description is None:
        if not cursor.nextset():
            plpy.error("SQL Server no devolvio el resultado esperado.")
    fila = cursor.fetchone()
    if fila is None:
        plpy.error("No se recibio la confirmacion de la escritura.")
    return fila[0]
finally:
    conexion.close()
$py$;
CREATE OR REPLACE FUNCTION puente_aeropuerto.tablas() RETURNS TABLE(tabla text,llave_primaria text,permite_escritura boolean) LANGUAGE plpython3u IMMUTABLE SECURITY INVOKER AS $py$
return [('Usuarios', 'IdUsuario', True), ('Roles', 'IdRol', True), ('Permisos', 'IdPermiso', True), ('BitacorasDeCambios', 'IdCambio', False), ('Paises', 'IdPais', True), ('Estados', 'IdEstado', True), ('Ciudades', 'IdCiudad', True), ('Aeropuertos', 'IdAeropuerto', True), ('Terminales', 'IdTerminal', True), ('Salas', 'IdSala', True), ('Puertas', 'IdPuerta', True), ('Pistas', 'IdPista', True), ('ZonasRestringidas', 'IdZonaRestringida', True), ('TiposDeAsientos', 'IdTipoAsiento', True), ('ClasesDeVuelos', 'IdClaseVuelo', True), ('TiposDeEquipajes', 'IdTipoEquipaje', True), ('TiposDeDocumentaciones', 'IdTipoDocumentacion', True), ('TiposDeCheckIns', 'IdTipoCheckIn', True), ('TiposDePagos', 'IdTipoPago', True), ('TiposDeAseguradoras', 'IdTipoAseguradora', True), ('TiposDeEstacionamientos', 'IdTipoEstacionamiento', True), ('TiposDeTransportes', 'IdTipoTransporte', True), ('TiposDeTiendas', 'IdTipoTienda', True), ('TiposDeClientes', 'IdTipoCliente', True), ('TiposDeProductos', 'IdTipoProducto', True), ('TiposDeProveedores', 'IdTipoProveedor', True), ('Aerolineas', 'IdAerolinea', True), ('OperacionesDeAerolineasEnTerminales', 'IdOperacion', True), ('Aviones', 'IdAvion', True), ('Asientos', 'IdAsiento', True), ('Vuelos', 'IdVuelo', True), ('Escalas', 'IdEscala', True), ('TarifasDeVuelos', 'IdTarifaVuelo', True), ('AsignacionesDePuertas', 'IdAsignacionPuerta', True), ('DatosFiscales', 'IdDatosFiscales', True), ('Pasajeros', 'IdPasajero', True), ('MotivosDeViajes', 'IdMotivoViaje', True), ('Equipajes', 'IdEquipaje', True), ('Documentaciones', 'IdDocumentacion', True), ('Boletos', 'IdBoleto', True), ('CheckIns', 'IdCheckIn', True), ('FiltrosDeSeguridad', 'IdFiltroSeguridad', True), ('Migraciones', 'IdMigracion', True), ('Aseguradoras', 'IdAseguradora', True), ('PolizasDeSeguros', 'IdPolizaSeguro', True), ('Pagos', 'IdPago', True), ('Facturas', 'IdFactura', True), ('VentasDeBoletos', 'IdVentaBoleto', True), ('Aduanas', 'IdAduana', True), ('Estacionamientos', 'IdEstacionamiento', True), ('UsosDeEstacionamientos', 'IdUsoEstacionamiento', True), ('AbonosDeEstacionamientos', 'IdAbonoEstacionamiento', True), ('TarifasDeEstacionamientos', 'IdTarifaEstacionamiento', True), ('AccesosDeEstacionamientos', 'IdAccesoEstacionamiento', True), ('ConveniosDeEstacionamientos', 'IdConvenioEstacionamiento', True), ('Transportes', 'IdTransporte', True), ('Conductores', 'IdConductor', True), ('RutasDeTransportes', 'IdRutaTransporte', True), ('ParadasDeTransportes', 'IdParadaTransporte', True), ('TarifasDeTransportes', 'IdTarifaTransporte', True), ('ServiciosDeTransportes', 'IdServicioTransporte', True), ('AutorizacionesDeTransportes', 'IdAutorizacionTransporte', True), ('AgenciasDeViajes', 'IdAgenciaViaje', True), ('Sucursales', 'IdSucursal', True), ('AgentesDeViajes', 'IdAgenteViaje', True), ('PaquetesDeViajes', 'IdPaqueteViaje', True), ('ReservasDeAgencias', 'IdReservaAgencia', True), ('DetallesDeReservas', 'IdDetalleReserva', True), ('ConveniosDeAgenciasConAerolineas', 'IdConvenioAgenciaAerolinea', True), ('ComisionesDeAgencias', 'IdComisionAgencia', True), ('ConveniosDeTransportes', 'IdConvenioTransporte', True), ('ReservasDeTransportes', 'IdReservaTransporte', True), ('ReservasDeEstacionamientos', 'IdReservaEstacionamiento', True), ('Horarios', 'IdHorario', True), ('Empleados', 'IdEmpleado', True), ('Departamentos', 'IdDepartamento', True), ('Puestos', 'IdPuesto', True), ('DepartamentosPuestos', 'IdDepartamentoPuesto', True), ('EmpleadosPuestos', 'IdEmpleadoPuesto', True), ('CredencialesDeEmpleados', 'IdCredencialEmpleado', True), ('RegistrosDeAccesos', 'IdRegistroAcceso', True), ('Tripulaciones', 'IdTripulacion', True), ('Tiendas', 'IdTienda', True), ('Clientes', 'IdCliente', True), ('Productos', 'IdProducto', True), ('Proveedores', 'IdProveedor', True), ('ComprasDeProductos', 'IdCompraProducto', True), ('DetallesDePedidos', 'IdDetallePedido', True), ('DetallesDeComprasDeProductos', 'IdDetalleCompraProducto', True), ('VentasDeProductos', 'IdVentaProducto', True), ('DetallesDeVentasDeProductos', 'IdDetalleVentaProducto', True), ('DetallesDeFacturas', 'IdDetalleFactura', True), ('NotasDeCreditos', 'IdNotaCredito', True), ('DetallesDeNotasDeCreditos', 'IdDetalleNotaCredito', True), ('Impuestos', 'IdImpuesto', True), ('ImpuestosDeDetallesDeFacturas', 'IdImpuestoDetalleFactura', True), ('ContratosDeTelecomunicaciones', 'IdContratoTelecomunicaciones', True), ('LineasTelefonicas', 'IdLineaTelefonica', True), ('Telefonos', 'IdTelefono', True), ('Llamadas', 'IdLlamada', True), ('RedesDeInternet', 'IdRedInternet', True), ('PuntosDeAcceso', 'IdPuntoAcceso', True), ('PoliticasDeAccesos', 'IdPoliticaAcceso', True), ('SesionesDeInternet', 'IdSesionInternet', True), ('DefinicionesDePermisos', 'IdDefinicionPermiso', True), ('DetallesDeCambios', 'IdDetalleCambio', False), ('Ventas', 'IdVenta', True), ('DiasDeSemanas', 'IdDiaSemana', True), ('HorariosDias', 'IdHorarioDia', True), ('CodigosPostales', 'IdCodigoPostal', True), ('Monedas', 'IdMoneda', True), ('TiposDeIdentificaciones', 'IdTipoIdentificacion', True), ('IdentificacionesDePasajeros', 'IdIdentificacionPasajero', True)]
$py$;
REVOKE ALL ON FUNCTION puente_aeropuerto.leer(text,integer,integer,integer) FROM PUBLIC;
REVOKE ALL ON FUNCTION puente_aeropuerto.escribir(text,text,integer,jsonb,integer,text) FROM PUBLIC;
REVOKE ALL ON FUNCTION puente_aeropuerto.tablas() FROM PUBLIC;
COMMIT;
-- Las funciones quedan disponibles al propietario/superusuario que las instala.

- Ejecutar en pgAdmin, en la MISMA base PostgreSQL donde funciono la conexion.
-- No crea/copía las 113 tablas. No ejecuta cambios de datos al instalarse.
BEGIN;
CREATE EXTENSION IF NOT EXISTS plpython3u;
CREATE SCHEMA IF NOT EXISTS puente_aeropuerto;
REVOKE ALL ON SCHEMA puente_aeropuerto FROM PUBLIC;
CREATE OR REPLACE FUNCTION puente_aeropuerto.leer(p_tabla text,p_id integer DEFAULT NULL,p_limite integer DEFAULT 100,p_desde_id integer DEFAULT 0) RETURNS jsonb LANGUAGE plpython3u VOLATILE SECURITY INVOKER AS $py$
import pyodbc
cadena = (
    "DRIVER={ODBC Driver 18 for SQL Server};"
    r"SERVER=lpc:Lore\SQLEXPRESS;"
    "DATABASE=Aeropuerto;Trusted_Connection=yes;"
    "Encrypt=yes;TrustServerCertificate=yes;"
)
if p_tabla is None or not 1 <= p_limite <= 1000 or p_desde_id < 0:
    plpy.error("Indica tabla, limite entre 1 y 1000 e ID inicial no negativo.")
conexion = pyodbc.connect(cadena, timeout=10, autocommit=True)
try:
    conexion.timeout = 30
    cursor = conexion.cursor()
    cursor.execute("EXEC dbo.PuenteAeropuertoLeer @Tabla=?,@IdRegistro=?,@Limite=?,@DesdeId=?",
                   p_tabla, p_id, p_limite, p_desde_id)
    while cursor.description is None:
        if not cursor.nextset():
            plpy.error("SQL Server no devolvio el resultado esperado.")
    fila = cursor.fetchone()
    if fila is None:
        plpy.error("No se recibio el JSON de lectura.")
    return fila[0]
finally:
    conexion.close()
$py$;
CREATE OR REPLACE FUNCTION puente_aeropuerto.escribir(p_tabla text,p_accion text,p_usuario integer,p_datos jsonb DEFAULT '{}'::jsonb,p_id integer DEFAULT NULL,p_motivo text DEFAULT NULL) RETURNS jsonb LANGUAGE plpython3u VOLATILE SECURITY INVOKER AS $py$
import pyodbc
cadena = (
    "DRIVER={ODBC Driver 18 for SQL Server};"
    r"SERVER=lpc:Lore\SQLEXPRESS;"
    "DATABASE=Aeropuerto;Trusted_Connection=yes;"
    "Encrypt=yes;TrustServerCertificate=yes;"
)
import json
if p_tabla is None or p_accion not in ("CREA", "MODIFICA", "ELIMINA"):
    plpy.error("Indica la tabla y una accion: CREA, MODIFICA o ELIMINA.")
if p_usuario is None or p_usuario < 1:
    plpy.error("Indica el ID real de un usuario ACTIVO de Aeropuerto.")
if p_motivo is not None and len(p_motivo) > 300:
    plpy.error("El motivo admite como maximo 300 caracteres.")
if p_datos is None:
    plpy.error("Datos debe ser un objeto JSON, usa {} cuando corresponda.")
datos = p_datos if isinstance(p_datos, str) else json.dumps(p_datos)
if not isinstance(json.loads(datos), dict):
    plpy.error("Datos debe ser un objeto JSON.")
conexion = pyodbc.connect(cadena, timeout=10, autocommit=True)
try:
    conexion.timeout = 60
    cursor = conexion.cursor()
    cursor.execute("EXEC dbo.PuenteAeropuertoEscribir @Tabla=?,@Accion=?,@IdUsuario=?,@Datos=?,@IdRegistro=?,@Motivo=?",
                   p_tabla, p_accion, p_usuario, datos, p_id, p_motivo)
    while cursor.description is None:
        if not cursor.nextset():
            plpy.error("SQL Server no devolvio el resultado esperado.")
    fila = cursor.fetchone()
    if fila is None:
        plpy.error("No se recibio la confirmacion de la escritura.")
    return fila[0]
finally:
    conexion.close()
$py$;
CREATE OR REPLACE FUNCTION puente_aeropuerto.tablas() RETURNS TABLE(tabla text,llave_primaria text,permite_escritura boolean) LANGUAGE plpython3u IMMUTABLE SECURITY INVOKER AS $py$
return [('Usuarios', 'IdUsuario', True), ('Roles', 'IdRol', True), ('Permisos', 'IdPermiso', True), ('BitacorasDeCambios', 'IdCambio', False), ('Paises', 'IdPais', True), ('Estados', 'IdEstado', True), ('Ciudades', 'IdCiudad', True), ('Aeropuertos', 'IdAeropuerto', True), ('Terminales', 'IdTerminal', True), ('Salas', 'IdSala', True), ('Puertas', 'IdPuerta', True), ('Pistas', 'IdPista', True), ('ZonasRestringidas', 'IdZonaRestringida', True), ('TiposDeAsientos', 'IdTipoAsiento', True), ('ClasesDeVuelos', 'IdClaseVuelo', True), ('TiposDeEquipajes', 'IdTipoEquipaje', True), ('TiposDeDocumentaciones', 'IdTipoDocumentacion', True), ('TiposDeCheckIns', 'IdTipoCheckIn', True), ('TiposDePagos', 'IdTipoPago', True), ('TiposDeAseguradoras', 'IdTipoAseguradora', True), ('TiposDeEstacionamientos', 'IdTipoEstacionamiento', True), ('TiposDeTransportes', 'IdTipoTransporte', True), ('TiposDeTiendas', 'IdTipoTienda', True), ('TiposDeClientes', 'IdTipoCliente', True), ('TiposDeProductos', 'IdTipoProducto', True), ('TiposDeProveedores', 'IdTipoProveedor', True), ('Aerolineas', 'IdAerolinea', True), ('OperacionesDeAerolineasEnTerminales', 'IdOperacion', True), ('Aviones', 'IdAvion', True), ('Asientos', 'IdAsiento', True), ('Vuelos', 'IdVuelo', True), ('Escalas', 'IdEscala', True), ('TarifasDeVuelos', 'IdTarifaVuelo', True), ('AsignacionesDePuertas', 'IdAsignacionPuerta', True), ('DatosFiscales', 'IdDatosFiscales', True), ('Pasajeros', 'IdPasajero', True), ('MotivosDeViajes', 'IdMotivoViaje', True), ('Equipajes', 'IdEquipaje', True), ('Documentaciones', 'IdDocumentacion', True), ('Boletos', 'IdBoleto', True), ('CheckIns', 'IdCheckIn', True), ('FiltrosDeSeguridad', 'IdFiltroSeguridad', True), ('Migraciones', 'IdMigracion', True), ('Aseguradoras', 'IdAseguradora', True), ('PolizasDeSeguros', 'IdPolizaSeguro', True), ('Pagos', 'IdPago', True), ('Facturas', 'IdFactura', True), ('VentasDeBoletos', 'IdVentaBoleto', True), ('Aduanas', 'IdAduana', True), ('Estacionamientos', 'IdEstacionamiento', True), ('UsosDeEstacionamientos', 'IdUsoEstacionamiento', True), ('AbonosDeEstacionamientos', 'IdAbonoEstacionamiento', True), ('TarifasDeEstacionamientos', 'IdTarifaEstacionamiento', True), ('AccesosDeEstacionamientos', 'IdAccesoEstacionamiento', True), ('ConveniosDeEstacionamientos', 'IdConvenioEstacionamiento', True), ('Transportes', 'IdTransporte', True), ('Conductores', 'IdConductor', True), ('RutasDeTransportes', 'IdRutaTransporte', True), ('ParadasDeTransportes', 'IdParadaTransporte', True), ('TarifasDeTransportes', 'IdTarifaTransporte', True), ('ServiciosDeTransportes', 'IdServicioTransporte', True), ('AutorizacionesDeTransportes', 'IdAutorizacionTransporte', True), ('AgenciasDeViajes', 'IdAgenciaViaje', True), ('Sucursales', 'IdSucursal', True), ('AgentesDeViajes', 'IdAgenteViaje', True), ('PaquetesDeViajes', 'IdPaqueteViaje', True), ('ReservasDeAgencias', 'IdReservaAgencia', True), ('DetallesDeReservas', 'IdDetalleReserva', True), ('ConveniosDeAgenciasConAerolineas', 'IdConvenioAgenciaAerolinea', True), ('ComisionesDeAgencias', 'IdComisionAgencia', True), ('ConveniosDeTransportes', 'IdConvenioTransporte', True), ('ReservasDeTransportes', 'IdReservaTransporte', True), ('ReservasDeEstacionamientos', 'IdReservaEstacionamiento', True), ('Horarios', 'IdHorario', True), ('Empleados', 'IdEmpleado', True), ('Departamentos', 'IdDepartamento', True), ('Puestos', 'IdPuesto', True), ('DepartamentosPuestos', 'IdDepartamentoPuesto', True), ('EmpleadosPuestos', 'IdEmpleadoPuesto', True), ('CredencialesDeEmpleados', 'IdCredencialEmpleado', True), ('RegistrosDeAccesos', 'IdRegistroAcceso', True), ('Tripulaciones', 'IdTripulacion', True), ('Tiendas', 'IdTienda', True), ('Clientes', 'IdCliente', True), ('Productos', 'IdProducto', True), ('Proveedores', 'IdProveedor', True), ('ComprasDeProductos', 'IdCompraProducto', True), ('DetallesDePedidos', 'IdDetallePedido', True), ('DetallesDeComprasDeProductos', 'IdDetalleCompraProducto', True), ('VentasDeProductos', 'IdVentaProducto', True), ('DetallesDeVentasDeProductos', 'IdDetalleVentaProducto', True), ('DetallesDeFacturas', 'IdDetalleFactura', True), ('NotasDeCreditos', 'IdNotaCredito', True), ('DetallesDeNotasDeCreditos', 'IdDetalleNotaCredito', True), ('Impuestos', 'IdImpuesto', True), ('ImpuestosDeDetallesDeFacturas', 'IdImpuestoDetalleFactura', True), ('ContratosDeTelecomunicaciones', 'IdContratoTelecomunicaciones', True), ('LineasTelefonicas', 'IdLineaTelefonica', True), ('Telefonos', 'IdTelefono', True), ('Llamadas', 'IdLlamada', True), ('RedesDeInternet', 'IdRedInternet', True), ('PuntosDeAcceso', 'IdPuntoAcceso', True), ('PoliticasDeAccesos', 'IdPoliticaAcceso', True), ('SesionesDeInternet', 'IdSesionInternet', True), ('DefinicionesDePermisos', 'IdDefinicionPermiso', True), ('DetallesDeCambios', 'IdDetalleCambio', False), ('Ventas', 'IdVenta', True), ('DiasDeSemanas', 'IdDiaSemana', True), ('HorariosDias', 'IdHorarioDia', True), ('CodigosPostales', 'IdCodigoPostal', True), ('Monedas', 'IdMoneda', True), ('TiposDeIdentificaciones', 'IdTipoIdentificacion', True), ('IdentificacionesDePasajeros', 'IdIdentificacionPasajero', True)]
$py$;
REVOKE ALL ON FUNCTION puente_aeropuerto.leer(text,integer,integer,integer) FROM PUBLIC;
REVOKE ALL ON FUNCTION puente_aeropuerto.escribir(text,text,integer,jsonb,integer,text) FROM PUBLIC;
REVOKE ALL ON FUNCTION puente_aeropuerto.tablas() FROM PUBLIC;
COMMIT;
-- Las funciones quedan disponibles al propietario/superusuario que las instala.
SELECT jsonb_pretty(
    puente_aeropuerto.leer('TiposDeEquipajes')
);

-- PRUEBA CON ESCRITURAS REALES: ejecutar una sola vez tras comprobar la lectura.
-- Agrega un tipo de equipaje de prueba, modifica su descripcion y lo da de baja.
-- El registro y sus tres eventos de auditoria quedan conservados en SQL Server.
-- Cada escribir() confirma su propia transaccion remota; un ROLLBACK de PostgreSQL
-- NO deshace las llamadas que SQL Server ya haya confirmado.
DO $$
DECLARE
    usuario integer;

	
    registro jsonb;
    identificador integer;
    nombre_prueba text := 'Prueba puente ' || to_char(clock_timestamp(),'YYYYMMDDHH24MISSUS');
BEGIN
    SELECT (u->>'IdUsuario')::integer INTO usuario
    FROM jsonb_array_elements(
        puente_aeropuerto.leer('Usuarios',p_limite=>1000)
    ) AS u
    WHERE u->>'Estatus'='ACTIVO'
    ORDER BY (u->>'IdUsuario')::integer
    LIMIT 1;

    IF usuario IS NULL THEN
        RAISE EXCEPTION 'Necesitas un usuario ACTIVO en Aeropuerto para atribuir la prueba.';
    END IF;

    registro := puente_aeropuerto.escribir(
        'TiposDeEquipajes','CREA',usuario,
        jsonb_build_object('Nombre',nombre_prueba,
                           'Descripcion','Creado desde PostgreSQL'),
        p_motivo=>'Demostracion de creacion a traves del puente'
    );
    identificador := (registro->>'IdTipoEquipaje')::integer;
    RAISE NOTICE 'CREA: ID real generado en SQL Server: %', identificador;

    registro := puente_aeropuerto.escribir(
        'TiposDeEquipajes','MODIFICA',usuario,
        jsonb_build_object('Descripcion','Modificado desde PostgreSQL'),
        p_id=>identificador,
        p_motivo=>'Demostracion de modificacion auditada'
    );
    RAISE NOTICE 'MODIFICA: %', registro;

    registro := puente_aeropuerto.escribir(
        'TiposDeEquipajes','ELIMINA',usuario,'{}'::jsonb,
        p_id=>identificador,
        p_motivo=>'Demostracion de baja logica auditada'
    );
    RAISE NOTICE 'ELIMINA: %', registro;
    RAISE NOTICE 'Verifica este ID tambien en SSMS: %',identificador;
END;
$$ LANGUAGE plpgsql;

-- En SSMS, para comprobar los registros de demostracion:
-- SELECT * FROM dbo.TiposDeEquipajes WHERE Nombre LIKE 'Prueba puente %';
-- SELECT b.*,d.NombreColumna,d.ValorAnterior,d.ValorNuevo
-- FROM dbo.BitacorasDeCambios b
-- JOIN dbo.DetallesDeCambios d ON d.IdCambio=b.IdCambio
-- WHERE b.TablaAfectada='TiposDeEquipajes'
-- ORDER BY b.IdCambio DESC;
SELECT v.*
FROM jsonb_to_recordset(
    puente_aeropuerto.leer('Vuelos', p_limite => 1000)
) AS v(
    "IdVuelo" integer,
    "IdAerolinea" integer,
    "IdAeropuertoOrigen" integer,
    "IdAeropuertoDestino" integer,
    "IdAvion" integer,
    "IdSala" integer,
    "NumeroVuelo" text,
    "SalidaProgramada" timestamp,
    "LlegadaProgramada" timestamp,
    "SalidaReal" timestamp,
    "LlegadaReal" timestamp,
    "EstadoVuelo" text,
    "CreadoPor" integer,
    "FechaCreacion" timestamp,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp,
    "Estatus" text
)
ORDER BY v."IdVuelo";