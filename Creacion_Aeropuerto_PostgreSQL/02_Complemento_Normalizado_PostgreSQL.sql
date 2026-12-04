-- Ejecuta en Aeropuerto, después de 01 y antes de 03.
-- Funciones de integridad, vistas y disparadores de auditoría del esquema actual.

BEGIN;
SET LOCAL standard_conforming_strings = on;
SET LOCAL search_path = pg_catalog;
SET LOCAL check_function_bodies = false;

--
-- Name: RegistrarCambioNormalizado(integer, text, integer, text, jsonb, jsonb, text, timestamp without time zone, integer); Type: FUNCTION; Schema: dbo; Owner: -
--

CREATE FUNCTION dbo."RegistrarCambioNormalizado"(p_usuario integer, p_tabla text, p_id integer, p_accion text, p_antes jsonb DEFAULT NULL::jsonb, p_despues jsonb DEFAULT NULL::jsonb, p_motivo text DEFAULT NULL::text, p_fecha timestamp without time zone DEFAULT NULL::timestamp without time zone, p_registrado_por integer DEFAULT NULL::integer) RETURNS integer
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'dbo'
    AS $$
DECLARE v_id integer; v_ahora timestamp := clock_timestamp() AT TIME ZONE 'UTC';
BEGIN
 IF p_accion NOT IN ('CREA','MODIFICA','ELIMINA') OR p_accion IS NULL THEN RAISE EXCEPTION 'Accion invalida'; END IF;
 IF p_tabla IN ('BitacorasDeCambios','DetallesDeCambios') THEN RAISE EXCEPTION 'No auditar recursivamente'; END IF;
 IF COALESCE(jsonb_typeof(p_antes),'object') <> 'object' OR COALESCE(jsonb_typeof(p_despues),'object') <> 'object' THEN
  RAISE EXCEPTION 'Enviar objetos JSON planos'; END IF;
 IF EXISTS(SELECT 1 FROM jsonb_each(COALESCE(p_antes,'{}')) x WHERE jsonb_typeof(x.value) IN ('array','object')) OR
    EXISTS(SELECT 1 FROM jsonb_each(COALESCE(p_despues,'{}')) x WHERE jsonb_typeof(x.value) IN ('array','object')) THEN
  RAISE EXCEPTION 'Solo valores escalares en auditoria'; END IF;
 INSERT INTO dbo."BitacorasDeCambios"("UsuarioAccion","TablaAfectada","IdRegistroAfectado","Accion","FechaHoraAccion","Motivo","CreadoPor","FechaCreacion","Estatus")
 VALUES(p_usuario,p_tabla,p_id,p_accion,COALESCE(p_fecha,v_ahora),p_motivo,COALESCE(p_registrado_por,p_usuario),v_ahora,true) RETURNING "IdCambio" INTO v_id;
 INSERT INTO dbo."DetallesDeCambios"("IdCambio","NombreColumna","ValorAnterior","ValorNuevo","CreadoPor","FechaCreacion","Estatus")
 SELECT v_id,COALESCE(a.key,d.key),a.value #>> '{}',d.value #>> '{}',COALESCE(p_registrado_por,p_usuario),v_ahora,true
 FROM jsonb_each(COALESCE(p_antes,'{}')) a FULL JOIN jsonb_each(COALESCE(p_despues,'{}')) d ON a.key=d.key
 WHERE p_accion IN ('CREA','ELIMINA') OR a.key IS NULL OR d.key IS NULL OR a.value IS DISTINCT FROM d.value;
 RETURN v_id;
END $$;


--
-- Name: ValidarIntegridadNormalizada(boolean); Type: FUNCTION; Schema: dbo; Owner: -
--

CREATE FUNCTION dbo."ValidarIntegridadNormalizada"(p_exigir_cierre boolean DEFAULT false) RETURNS void
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'dbo'
    AS $$
BEGIN
 PERFORM pg_advisory_xact_lock(11326001);
 IF EXISTS(SELECT 1 FROM "dbo"."VentasDeBoletos" AS "b" JOIN "dbo"."VentasDeProductos" AS "p" ON "p"."IdVenta" = "b"."IdVenta") THEN RAISE EXCEPTION 'Integridad: NF_01'; END IF;
 IF EXISTS(SELECT 1 FROM "dbo"."Ventas" AS "v" LEFT JOIN "dbo"."VentasDeBoletos" AS "b" ON "b"."IdVenta" = "v"."IdVenta" LEFT JOIN "dbo"."VentasDeProductos" AS "p" ON "p"."IdVenta" = "v"."IdVenta" LEFT JOIN "dbo"."Facturas" AS "f" ON "f"."IdVenta" = "v"."IdVenta" WHERE "v"."EstadoVenta" IN ('CONFIRMADA', 'ANULADA') AND ("f"."IdFactura" IS NULL OR ("b"."IdVentaBoleto" IS NULL AND "p"."IdVentaProducto" IS NULL))) THEN RAISE EXCEPTION 'Integridad: NF_02'; END IF;
 IF EXISTS(SELECT 1 FROM "dbo"."Ventas" AS "v" JOIN "dbo"."Facturas" AS "f" ON "f"."IdVenta" = "v"."IdVenta" WHERE "v"."EstadoVenta" = 'CONFIRMADA' AND NOT EXISTS(SELECT 1 FROM "dbo"."DetallesDeFacturas" AS "d" WHERE "d"."IdFactura" = "f"."IdFactura" AND "d"."BajaLogica" = false)) THEN RAISE EXCEPTION 'Integridad: NF_03'; END IF;
 IF EXISTS(SELECT 1 FROM "dbo"."Ventas" AS "v" JOIN "dbo"."VentasDeBoletos" AS "b" ON "b"."IdVenta" = "v"."IdVenta" WHERE "v"."EstadoVenta" = 'CONFIRMADA' AND NOT EXISTS(SELECT 1 FROM "dbo"."Boletos" AS "d" WHERE "d"."IdVentaBoleto" = "b"."IdVentaBoleto" AND "d"."BajaLogica" = false)) THEN RAISE EXCEPTION 'Integridad: NF_04'; END IF;
 IF EXISTS(SELECT 1 FROM "dbo"."Ventas" AS "v" JOIN "dbo"."VentasDeProductos" AS "p" ON "p"."IdVenta" = "v"."IdVenta" WHERE "v"."EstadoVenta" = 'CONFIRMADA' AND NOT EXISTS(SELECT 1 FROM "dbo"."DetallesDeVentasDeProductos" AS "d" WHERE "d"."IdVentaProducto" = "p"."IdVentaProducto" AND "d"."BajaLogica" = false)) THEN RAISE EXCEPTION 'Integridad: NF_05'; END IF;
 IF EXISTS(SELECT 1 FROM "dbo"."Boletos" AS "b" JOIN "dbo"."VentasDeBoletos" AS "v" ON "v"."IdVentaBoleto" = "b"."IdVentaBoleto" JOIN "dbo"."TarifasDeVuelos" AS "t" ON "t"."IdTarifaVuelo" = "b"."IdTarifaVuelo" WHERE "v"."IdVuelo" <> "t"."IdVuelo") THEN RAISE EXCEPTION 'Integridad: NF_06'; END IF;
 IF EXISTS(SELECT 1 FROM "dbo"."Boletos" AS "b" JOIN "dbo"."TarifasDeVuelos" AS "t" ON "t"."IdTarifaVuelo" = "b"."IdTarifaVuelo" JOIN "dbo"."Vuelos" AS "v" ON "v"."IdVuelo" = "t"."IdVuelo" JOIN "dbo"."Asientos" AS "a" ON "a"."IdAsiento" = "b"."IdAsiento" WHERE "b"."BajaLogica" = false AND "a"."IdAvion" <> "v"."IdAvion") THEN RAISE EXCEPTION 'Integridad: NF_07'; END IF;
 IF EXISTS(SELECT "t"."IdVuelo", "b"."IdAsiento" FROM "dbo"."Boletos" AS "b" JOIN "dbo"."TarifasDeVuelos" AS "t" ON "t"."IdTarifaVuelo" = "b"."IdTarifaVuelo" WHERE "b"."BajaLogica" = false AND NOT "b"."IdAsiento" IS NULL GROUP BY "t"."IdVuelo", "b"."IdAsiento" HAVING COUNT(*) > 1) THEN RAISE EXCEPTION 'Integridad: NF_08'; END IF;
 IF EXISTS(SELECT 1 FROM "dbo"."CheckIns" AS "c" JOIN "dbo"."Boletos" AS "b" ON "b"."IdBoleto" = "c"."IdBoleto" WHERE "c"."BajaLogica" = false AND ("b"."IdAsiento" IS NULL OR "b"."BajaLogica" = true)) THEN RAISE EXCEPTION 'Integridad: NF_09'; END IF;
 IF EXISTS(SELECT 1 FROM "dbo"."VentasDeBoletos" AS "vb" JOIN "dbo"."Ventas" AS "v" ON "v"."IdVenta" = "vb"."IdVenta" JOIN "dbo"."Facturas" AS "f" ON "f"."IdVenta" = "v"."IdVenta" JOIN "dbo"."Pagos" AS "p" ON "p"."IdPago" = "vb"."IdPago" WHERE "f"."IdMoneda" <> "p"."IdMoneda") THEN RAISE EXCEPTION 'Integridad: NF_10'; END IF;
 IF EXISTS(SELECT 1 FROM "dbo"."Boletos" AS "b" JOIN "dbo"."TarifasDeVuelos" AS "t" ON "t"."IdTarifaVuelo" = "b"."IdTarifaVuelo" JOIN "dbo"."VentasDeBoletos" AS "vb" ON "vb"."IdVentaBoleto" = "b"."IdVentaBoleto" JOIN "dbo"."Facturas" AS "f" ON "f"."IdVenta" = "vb"."IdVenta" WHERE "f"."IdMoneda" <> "t"."IdMoneda") THEN RAISE EXCEPTION 'Integridad: NF_11'; END IF;
 IF EXISTS(SELECT 1 FROM "dbo"."ReservasDeTransportes" AS "r" JOIN "dbo"."ServiciosDeTransportes" AS "s" ON "s"."IdServicioTransporte" = "r"."IdServicioTransporte" JOIN "dbo"."TarifasDeTransportes" AS "t" ON "t"."IdTarifaTransporte" = "r"."IdTarifaTransporte" WHERE "s"."IdRutaTransporte" <> "t"."IdRutaTransporte") THEN RAISE EXCEPTION 'Integridad: NF_12'; END IF;
 IF EXISTS(SELECT 1 FROM "dbo"."SesionesDeInternet" AS "s" JOIN "dbo"."PuntosDeAcceso" AS "p" ON "p"."IdPuntoAcceso" = "s"."IdPuntoAcceso" JOIN "dbo"."PoliticasDeAccesos" AS "a" ON "a"."IdPoliticaAcceso" = "s"."IdPoliticaAcceso" WHERE "p"."IdRedInternet" <> "a"."IdRedInternet") THEN RAISE EXCEPTION 'Integridad: NF_13'; END IF;
 IF EXISTS(SELECT 1 FROM "dbo"."AsignacionesDePuertas" AS "a" JOIN "dbo"."Puertas" AS "p" ON "p"."IdPuerta" = "a"."IdPuerta" JOIN "dbo"."Salas" AS "s" ON "s"."IdSala" = "p"."IdSala" JOIN "dbo"."Terminales" AS "t" ON "t"."IdTerminal" = "s"."IdTerminal" JOIN "dbo"."Vuelos" AS "v" ON "v"."IdVuelo" = "a"."IdVuelo" WHERE "t"."IdAeropuerto" <> "v"."IdAeropuertoOrigen") THEN RAISE EXCEPTION 'Integridad: NF_14'; END IF;
 IF EXISTS(SELECT 1 FROM "dbo"."AsignacionesDePuertas" AS "a" JOIN "dbo"."AsignacionesDePuertas" AS "b" ON "a"."IdVuelo" = "b"."IdVuelo" AND "a"."IdAsignacionPuerta" < "b"."IdAsignacionPuerta" WHERE "a"."BajaLogica" = false AND "b"."BajaLogica" = false AND "a"."FechaHoraInicio" < COALESCE("b"."FechaHoraFin", TO_TIMESTAMP('9999-12-31T23:59:59', 'YYYY-MM-DDTHH24:MI:SS.US')) AND "b"."FechaHoraInicio" < COALESCE("a"."FechaHoraFin", TO_TIMESTAMP('9999-12-31T23:59:59', 'YYYY-MM-DDTHH24:MI:SS.US'))) THEN RAISE EXCEPTION 'Integridad: NF_15'; END IF;
 IF EXISTS(SELECT 1 FROM "dbo"."DetallesDeNotasDeCreditos" AS "d" JOIN "dbo"."NotasDeCreditos" AS "n" ON "n"."IdNotaCredito" = "d"."IdNotaCredito" JOIN "dbo"."DetallesDeFacturas" AS "f" ON "f"."IdDetalleFactura" = "d"."IdDetalleFactura" WHERE "n"."IdFactura" <> "f"."IdFactura") THEN RAISE EXCEPTION 'Integridad: NF_16'; END IF;
 IF EXISTS(SELECT "d"."IdDetalleFactura" FROM "dbo"."DetallesDeNotasDeCreditos" AS "d" JOIN "dbo"."NotasDeCreditos" AS "n" ON "n"."IdNotaCredito" = "d"."IdNotaCredito" JOIN "dbo"."DetallesDeFacturas" AS "f" ON "f"."IdDetalleFactura" = "d"."IdDetalleFactura" WHERE "d"."BajaLogica" = false AND "n"."BajaLogica" = false GROUP BY "d"."IdDetalleFactura", "f"."Cantidad" HAVING SUM("d"."Cantidad") > "f"."Cantidad") THEN RAISE EXCEPTION 'Integridad: NF_17'; END IF;
 IF EXISTS(SELECT 1 FROM "dbo"."ReservasDeAgencias" AS "a" JOIN "dbo"."ReservasDeTransportes" AS "r" ON "r"."IdReservaAgencia" = "a"."IdReservaAgencia" JOIN "dbo"."TarifasDeTransportes" AS "t" ON "t"."IdTarifaTransporte" = "r"."IdTarifaTransporte" WHERE "a"."IdMoneda" <> "t"."IdMoneda") THEN RAISE EXCEPTION 'Integridad: NF_18'; END IF;
 IF EXISTS(SELECT 1 FROM "dbo"."ReservasDeAgencias" AS "a" JOIN "dbo"."ReservasDeEstacionamientos" AS "r" ON "r"."IdReservaAgencia" = "a"."IdReservaAgencia" JOIN "dbo"."TarifasDeEstacionamientos" AS "t" ON "t"."IdTarifaEstacionamiento" = "r"."IdTarifaEstacionamiento" WHERE "a"."IdMoneda" <> "t"."IdMoneda") THEN RAISE EXCEPTION 'Integridad: NF_19'; END IF;
 IF EXISTS(SELECT 1 FROM "dbo"."CheckIns" AS "c" JOIN "dbo"."Boletos" AS "b" ON "b"."IdBoleto" = "c"."IdBoleto" JOIN "dbo"."IdentificacionesDePasajeros" AS "i" ON "i"."IdIdentificacionPasajero" = "c"."IdIdentificacionPasajero" WHERE "b"."IdPasajero" <> "i"."IdPasajero") THEN RAISE EXCEPTION 'Integridad: NF_20'; END IF;
 IF EXISTS(SELECT 1 FROM "dbo"."CheckIns" AS "c" JOIN "dbo"."IdentificacionesDePasajeros" AS "i" ON "i"."IdIdentificacionPasajero" = "c"."IdIdentificacionPasajero" WHERE (NOT "i"."FechaVencimiento" IS NULL AND "i"."FechaVencimiento" < CAST("c"."FechaHoraCheckIn" AS DATE)) OR (NOT "i"."FechaExpedicion" IS NULL AND "i"."FechaExpedicion" > CAST("c"."FechaHoraCheckIn" AS DATE))) THEN RAISE EXCEPTION 'Integridad: NF_21'; END IF;
 IF (SELECT COUNT(*) FROM (SELECT "b"."IdPasajero", "t"."IdVuelo" FROM "dbo"."Boletos" AS "b" JOIN "dbo"."TarifasDeVuelos" AS "t" ON "t"."IdTarifaVuelo" = "b"."IdTarifaVuelo" WHERE "b"."BajaLogica" = false GROUP BY "b"."IdPasajero", "t"."IdVuelo" HAVING COUNT(*) > 1) AS "errores") <> 0 THEN RAISE EXCEPTION 'Integridad: Boleto_duplicado_pasajero_vuelo'; END IF;
 IF (SELECT COUNT(*) FROM "dbo"."CheckIns" AS "c" JOIN "dbo"."Boletos" AS "b" ON "b"."IdBoleto" = "c"."IdBoleto" JOIN "dbo"."IdentificacionesDePasajeros" AS "i" ON "i"."IdIdentificacionPasajero" = "c"."IdIdentificacionPasajero" WHERE "b"."IdPasajero" <> "i"."IdPasajero") <> 0 THEN RAISE EXCEPTION 'Integridad: Identificacion_ajena'; END IF;
 IF (SELECT COUNT(*) FROM "dbo"."CheckIns" AS "c" JOIN "dbo"."Boletos" AS "b" ON "b"."IdBoleto" = "c"."IdBoleto" JOIN "dbo"."TarifasDeVuelos" AS "t" ON "t"."IdTarifaVuelo" = "b"."IdTarifaVuelo" JOIN "dbo"."Vuelos" AS "v" ON "v"."IdVuelo" = "t"."IdVuelo" WHERE "c"."FechaHoraCheckIn" >= "v"."SalidaProgramada") <> 0 THEN RAISE EXCEPTION 'Integridad: CheckIn_posterior_salida'; END IF;
 IF (SELECT COUNT(*) FROM "dbo"."CheckIns" AS "c" JOIN "dbo"."Boletos" AS "b" ON "b"."IdBoleto" = "c"."IdBoleto" WHERE "c"."FechaHoraCheckIn" < "b"."FechaEmision") <> 0 THEN RAISE EXCEPTION 'Integridad: CheckIn_anterior_emision'; END IF;
 IF (SELECT COUNT(*) FROM "dbo"."Equipajes" AS "e" LEFT JOIN "dbo"."CheckIns" AS "c" ON "c"."IdCheckIn" = "e"."IdCheckIn" WHERE "c"."IdCheckIn" IS NULL) <> 0 THEN RAISE EXCEPTION 'Integridad: Equipo_sin_checkin'; END IF;
 IF (SELECT COUNT(*) FROM "dbo"."Documentaciones" AS "d" LEFT JOIN "dbo"."Boletos" AS "b" ON "b"."IdBoleto" = "d"."IdBoleto" WHERE "b"."IdBoleto" IS NULL) <> 0 THEN RAISE EXCEPTION 'Integridad: Documentacion_sin_boleto'; END IF;
 IF (SELECT COUNT(*) FROM "dbo"."AsignacionesDePuertas" AS "a" JOIN "dbo"."Puertas" AS "p" ON "p"."IdPuerta" = "a"."IdPuerta" JOIN "dbo"."Salas" AS "s" ON "s"."IdSala" = "p"."IdSala" JOIN "dbo"."Terminales" AS "te" ON "te"."IdTerminal" = "s"."IdTerminal" JOIN "dbo"."Vuelos" AS "v" ON "v"."IdVuelo" = "a"."IdVuelo" WHERE "te"."IdAeropuerto" <> "v"."IdAeropuertoOrigen") <> 0 THEN RAISE EXCEPTION 'Integridad: Puertas_aeropuerto_origen'; END IF;
 IF (SELECT COUNT(*) FROM "dbo"."ComprasDeProductos" AS "c" WHERE ABS((SELECT SUM("ImporteAsignado") FROM "dbo"."DetallesDePedidos" AS "p" WHERE "p"."IdCompraProducto" = "c"."IdCompraProducto") - (SELECT SUM("Cantidad" * "CostoUnitario" - "Descuento") FROM "dbo"."DetallesDeComprasDeProductos" AS "d" WHERE "d"."IdCompraProducto" = "c"."IdCompraProducto")) > 0.0001) <> 0 THEN RAISE EXCEPTION 'Integridad: Compras_reparto'; END IF;
 IF (SELECT COUNT(*) FROM "dbo"."Empleados" AS "e" WHERE (SELECT COUNT(*) FROM "dbo"."CredencialesDeEmpleados" AS "c" WHERE "c"."IdEmpleado" = "e"."IdEmpleado") <> 1) <> 0 THEN RAISE EXCEPTION 'Integridad: Credencial_por_empleado'; END IF;
 IF (SELECT COUNT(*) FROM "dbo"."RegistrosDeAccesos" AS "r" JOIN "dbo"."CredencialesDeEmpleados" AS "c" ON "c"."IdCredencialEmpleado" = "r"."IdCredencialEmpleado" JOIN "dbo"."Empleados" AS "e" ON "e"."IdEmpleado" = "c"."IdEmpleado" JOIN "dbo"."ZonasRestringidas" AS "z" ON "z"."IdZonaRestringida" = "r"."IdZonaRestringida" WHERE "e"."IdAeropuerto" <> "z"."IdAeropuerto") <> 0 THEN RAISE EXCEPTION 'Integridad: Acceso_aeropuerto_empleado'; END IF;
 IF (SELECT COUNT(*) FROM "dbo"."SesionesDeInternet" AS "s" JOIN "dbo"."PuntosDeAcceso" AS "p" ON "p"."IdPuntoAcceso" = "s"."IdPuntoAcceso" JOIN "dbo"."PoliticasDeAccesos" AS "a" ON "a"."IdPoliticaAcceso" = "s"."IdPoliticaAcceso" WHERE "p"."IdRedInternet" <> "a"."IdRedInternet") <> 0 THEN RAISE EXCEPTION 'Integridad: Internet_politica_red'; END IF;
 IF p_exigir_cierre THEN
 IF EXISTS(SELECT 1 FROM dbo."Ventas" WHERE "EstadoVenta"='BORRADOR' AND "BajaLogica" = false) THEN
  RAISE EXCEPTION 'Quedan ventas en borrador'; END IF;
 IF EXISTS(SELECT 1 FROM dbo."Empleados" e WHERE e."Estatus" = true AND NOT EXISTS(
    SELECT 1 FROM dbo."CredencialesDeEmpleados" c WHERE c."IdEmpleado"=e."IdEmpleado" AND c."Estatus" = true)) THEN
  RAISE EXCEPTION 'Cada empleado activo necesita su credencial'; END IF;
 END IF;
END $$;


--
-- Name: auditar_fila(); Type: FUNCTION; Schema: dbo; Owner: -
--

CREATE FUNCTION dbo.auditar_fila() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'dbo'
    AS $$
DECLARE v_old jsonb; v_new jsonb; v_action text; v_id integer; v_time timestamp;
BEGIN
 v_new:=to_jsonb(NEW)-ARRAY['CreadoPor','FechaCreacion','ModificadoPor','FechaModificacion','EliminadoPor','FechaEliminacion'];
 v_id := (v_new->>TG_ARGV[0])::integer;
 IF TG_OP='INSERT' THEN v_action:='CREA'; v_time:=NEW."FechaCreacion";
 ELSE
  v_old:=to_jsonb(OLD)-ARRAY['CreadoPor','FechaCreacion','ModificadoPor','FechaModificacion','EliminadoPor','FechaEliminacion'];
  v_action:=CASE WHEN NEW."BajaLogica" = true THEN 'ELIMINA' ELSE 'MODIFICA' END;
  v_time:=CASE WHEN v_action='ELIMINA' THEN NEW."FechaEliminacion" ELSE NEW."FechaModificacion" END;
 END IF;
 PERFORM dbo."RegistrarCambioNormalizado"(dbo.usuario_actual_auditoria(),TG_TABLE_NAME,v_id,v_action,v_old,v_new,
  NULLIF(current_setting('aeropuerto.motivo',true),''),v_time);
 RETURN NULL;
END $$;


--
-- Name: bloquear_escrituras(); Type: FUNCTION; Schema: dbo; Owner: -
--

CREATE FUNCTION dbo.bloquear_escrituras() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'dbo'
    AS $$
BEGIN PERFORM pg_advisory_xact_lock(11326001); RETURN NULL; END $$;


--
-- Name: comprobar_reglas(); Type: FUNCTION; Schema: dbo; Owner: -
--

CREATE FUNCTION dbo.comprobar_reglas() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'dbo'
    AS $$
BEGIN PERFORM dbo."ValidarIntegridadNormalizada"(false); RETURN NULL; END $$;


--
-- Name: monedas_historicas(); Type: FUNCTION; Schema: dbo; Owner: -
--

CREATE FUNCTION dbo.monedas_historicas() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'dbo'
    AS $$
BEGIN
 IF TG_TABLE_NAME='Monedas' THEN
  IF NEW."CodigoISO3" IS DISTINCT FROM OLD."CodigoISO3" OR NEW."Decimales" IS DISTINCT FROM OLD."Decimales" THEN
   RAISE EXCEPTION 'Codigo y precision monetaria son inmutables'; END IF;
 ELSIF TG_TABLE_NAME='Facturas' THEN
  IF NEW."IdMoneda"<>OLD."IdMoneda" AND EXISTS(SELECT 1 FROM dbo."Ventas" WHERE "IdVenta"=OLD."IdVenta" AND "EstadoVenta" IN ('CONFIRMADA','ANULADA')) THEN
   RAISE EXCEPTION 'No cambiar la moneda de una factura historica'; END IF;
 ELSIF TG_TABLE_NAME='TarifasDeEstacionamientos' THEN
  IF NEW."IdMoneda"<>OLD."IdMoneda" AND EXISTS(SELECT 1 FROM dbo."ReservasDeEstacionamientos" WHERE "IdTarifaEstacionamiento"=OLD."IdTarifaEstacionamiento") THEN
   RAISE EXCEPTION 'La tarifa utilizada conserva su moneda'; END IF;
 ELSIF TG_TABLE_NAME='TarifasDeTransportes' THEN
  IF NEW."IdMoneda"<>OLD."IdMoneda" AND EXISTS(SELECT 1 FROM dbo."ReservasDeTransportes" WHERE "IdTarifaTransporte"=OLD."IdTarifaTransporte") THEN
   RAISE EXCEPTION 'La tarifa utilizada conserva su moneda'; END IF;
 END IF;
 RETURN NEW;
END $$;


--
-- Name: preparar_auditoria(); Type: FUNCTION; Schema: dbo; Owner: -
--

CREATE FUNCTION dbo.preparar_auditoria() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'dbo'
    AS $$
DECLARE v integer; v_now timestamp := clock_timestamp() AT TIME ZONE 'UTC'; vj jsonb;
BEGIN
 IF TG_OP='DELETE' THEN RAISE EXCEPTION 'Utiliza baja logica: UPDATE ... SET "Estatus" = false, "BajaLogica" = true'; END IF;
 v := dbo.usuario_actual_auditoria();
 IF TG_OP='INSERT' THEN
  NEW."CreadoPor":=v; NEW."FechaCreacion":=v_now;
  NEW."ModificadoPor":=NULL; NEW."FechaModificacion":=NULL;
  NEW."EliminadoPor":=NULL; NEW."FechaEliminacion":=NULL;
  IF NEW."BajaLogica" = true THEN RAISE EXCEPTION 'Crear activo o inactivo; dar de baja despues'; END IF;
 ELSE
  IF (to_jsonb(NEW)->TG_ARGV[0]) IS DISTINCT FROM (to_jsonb(OLD)->TG_ARGV[0]) THEN RAISE EXCEPTION 'No cambiar la llave primaria'; END IF;
  IF OLD."BajaLogica" = true THEN RAISE EXCEPTION 'Registro dado de baja; no se modifica'; END IF;
  NEW."CreadoPor":=OLD."CreadoPor"; NEW."FechaCreacion":=OLD."FechaCreacion";
  IF NEW."BajaLogica" = true THEN
   NEW."EliminadoPor":=v; NEW."FechaEliminacion":=v_now;
   NEW."ModificadoPor":=OLD."ModificadoPor"; NEW."FechaModificacion":=OLD."FechaModificacion";
  ELSE
   NEW."ModificadoPor":=v; NEW."FechaModificacion":=v_now;
   NEW."EliminadoPor":=OLD."EliminadoPor"; NEW."FechaEliminacion":=OLD."FechaEliminacion";
  END IF;
 END IF;
 RETURN NEW;
END $$;


--
-- Name: usuario_actual_auditoria(); Type: FUNCTION; Schema: dbo; Owner: -
--

CREATE FUNCTION dbo.usuario_actual_auditoria() RETURNS integer
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'dbo'
    AS $$
DECLARE v integer;
BEGIN
 v := NULLIF(current_setting('aeropuerto.usuario_id',true),'')::integer;
 IF v IS NULL OR NOT EXISTS(SELECT 1 FROM dbo."Usuarios" WHERE "IdUsuario"=v AND "Estatus" = true) THEN
  RAISE EXCEPTION 'Indica un usuario activo: BEGIN; SELECT set_config(''aeropuerto.usuario_id'',''1'',true); ... COMMIT;';
 END IF;
 RETURN v;
END $$;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: vAsientosConComponentes; Type: VIEW; Schema: dbo; Owner: -
--

CREATE VIEW dbo."vAsientosConComponentes" AS
 SELECT "IdAsiento",
    "IdAvion",
    "IdTipoAsiento",
    "IdClaseVuelo",
    "Numero",
    "CreadoPor",
    "FechaCreacion",
    "ModificadoPor",
    "FechaModificacion",
    "EliminadoPor",
    "FechaEliminacion",
    "Estatus",
    ("substring"(("Numero")::text, '^([0-9]{1,4})[^0-9]'::text))::smallint AS "Fila",
    "substring"(("Numero")::text, '^[0-9]+([^0-9].*)$'::text) AS "Letra"
   FROM dbo."Asientos" a;


--
-- Name: vBoletosConContexto; Type: VIEW; Schema: dbo; Owner: -
--

CREATE VIEW dbo."vBoletosConContexto" AS
 SELECT b."IdBoleto",
    b."IdPasajero",
    b."IdVentaBoleto",
    b."IdTarifaVuelo",
    b."IdAsiento",
    b."CodigoBoleto",
    b."FechaEmision",
    b."PrecioPactado",
    b."CreadoPor",
    b."FechaCreacion",
    b."ModificadoPor",
    b."FechaModificacion",
    b."EliminadoPor",
    b."FechaEliminacion",
    b."Estatus",
    t."IdVuelo",
    v."IdVenta",
    v."IdCliente" AS "IdClienteComprador",
    f."IdFactura",
    f."IdMoneda",
    m."CodigoISO3" AS "Moneda"
   FROM (((((dbo."Boletos" b
     JOIN dbo."TarifasDeVuelos" t ON ((t."IdTarifaVuelo" = b."IdTarifaVuelo")))
     JOIN dbo."VentasDeBoletos" vb ON ((vb."IdVentaBoleto" = b."IdVentaBoleto")))
     JOIN dbo."Ventas" v ON ((v."IdVenta" = vb."IdVenta")))
     LEFT JOIN dbo."Facturas" f ON ((f."IdVenta" = v."IdVenta")))
     LEFT JOIN dbo."Monedas" m ON ((m."IdMoneda" = f."IdMoneda")));


--
-- Name: vCheckInsConContexto; Type: VIEW; Schema: dbo; Owner: -
--

CREATE VIEW dbo."vCheckInsConContexto" AS
 SELECT c."IdCheckIn",
    c."IdBoleto",
    c."IdTipoCheckIn",
    c."FechaHoraCheckIn",
    c."CodigoEmbarque",
    c."Observaciones",
    c."IdIdentificacionPasajero",
    c."IdentidadVerificada",
    c."CreadoPor",
    c."FechaCreacion",
    c."ModificadoPor",
    c."FechaModificacion",
    c."EliminadoPor",
    c."FechaEliminacion",
    c."Estatus",
    b."IdVuelo",
    b."IdPasajero",
    i."NumeroIdentificacion",
    t."Nombre" AS "TipoIdentificacion"
   FROM (((dbo."CheckIns" c
     JOIN dbo."vBoletosConContexto" b ON ((b."IdBoleto" = c."IdBoleto")))
     JOIN dbo."IdentificacionesDePasajeros" i ON ((i."IdIdentificacionPasajero" = c."IdIdentificacionPasajero")))
     JOIN dbo."TiposDeIdentificaciones" t ON ((t."IdTipoIdentificacion" = i."IdTipoIdentificacion")));


--
-- Name: vComisionesConImportes; Type: VIEW; Schema: dbo; Owner: -
--

CREATE VIEW dbo."vComisionesConImportes" AS
 SELECT c."IdComisionAgencia",
    c."IdConvenioAgenciaAerolinea",
    c."IdVentaBoleto",
    c."FechaHoraComision",
    c."PorcentajeAplicado",
    c."BaseComision",
    c."CreadoPor",
    c."FechaCreacion",
    c."ModificadoPor",
    c."FechaModificacion",
    c."EliminadoPor",
    c."FechaEliminacion",
    c."Estatus",
    f."IdMoneda",
    (round(((c."BaseComision" * c."PorcentajeAplicado") / (100)::numeric), (m."Decimales")::integer))::numeric(19,4) AS "Importe"
   FROM (((dbo."ComisionesDeAgencias" c
     JOIN dbo."VentasDeBoletos" v ON ((v."IdVentaBoleto" = c."IdVentaBoleto")))
     JOIN dbo."Facturas" f ON ((f."IdVenta" = v."IdVenta")))
     JOIN dbo."Monedas" m ON ((m."IdMoneda" = f."IdMoneda")));


--
-- Name: vComprasConTotales; Type: VIEW; Schema: dbo; Owner: -
--

CREATE VIEW dbo."vComprasConTotales" AS
 SELECT c."IdCompraProducto",
    c."IdProveedor",
    c."Folio",
    c."FechaHoraCompra",
    c."IdMoneda",
    c."CreadoPor",
    c."FechaCreacion",
    c."ModificadoPor",
    c."FechaModificacion",
    c."EliminadoPor",
    c."FechaEliminacion",
    c."Estatus",
    (COALESCE(d."Total", (0)::numeric))::numeric(19,4) AS "Total"
   FROM (dbo."ComprasDeProductos" c
     LEFT JOIN LATERAL ( SELECT sum(round(((d_1."Cantidad" * d_1."CostoUnitario") - d_1."Descuento"), (m."Decimales")::integer)) AS "Total"
           FROM ((dbo."DetallesDeComprasDeProductos" d_1
             JOIN dbo."ComprasDeProductos" cc ON ((cc."IdCompraProducto" = d_1."IdCompraProducto")))
             JOIN dbo."Monedas" m ON ((m."IdMoneda" = cc."IdMoneda")))
          WHERE ((d_1."IdCompraProducto" = c."IdCompraProducto") AND (d_1."BajaLogica" = false))) d ON (true));


--
-- Name: vDocumentacionesConContexto; Type: VIEW; Schema: dbo; Owner: -
--

CREATE VIEW dbo."vDocumentacionesConContexto" AS
 SELECT d."IdDocumentacion",
    d."IdBoleto",
    d."IdTipoDocumentacion",
    d."CodigoDocumentacion",
    d."Descripcion",
    d."Cantidad",
    d."PesoTotalKg",
    d."LargoCm",
    d."AnchoCm",
    d."AltoCm",
    d."RequiereAutorizacion",
    d."EstadoRevision",
    d."Observaciones",
    d."CreadoPor",
    d."FechaCreacion",
    d."ModificadoPor",
    d."FechaModificacion",
    d."EliminadoPor",
    d."FechaEliminacion",
    d."Estatus",
    b."IdPasajero",
    t."IdVuelo"
   FROM ((dbo."Documentaciones" d
     JOIN dbo."Boletos" b ON ((b."IdBoleto" = d."IdBoleto")))
     JOIN dbo."TarifasDeVuelos" t ON ((t."IdTarifaVuelo" = b."IdTarifaVuelo")));


--
-- Name: vEquipajesConContexto; Type: VIEW; Schema: dbo; Owner: -
--

CREATE VIEW dbo."vEquipajesConContexto" AS
 SELECT e."IdEquipaje",
    e."IdCheckIn",
    e."IdTipoEquipaje",
    e."Etiqueta",
    e."PesoKg",
    e."ModalidadTransporte",
    e."LargoCm",
    e."AnchoCm",
    e."AltoCm",
    e."Descripcion",
    e."CreadoPor",
    e."FechaCreacion",
    e."ModificadoPor",
    e."FechaModificacion",
    e."EliminadoPor",
    e."FechaEliminacion",
    e."Estatus",
    c."IdBoleto",
    b."IdPasajero",
    t."IdVuelo"
   FROM (((dbo."Equipajes" e
     JOIN dbo."CheckIns" c ON ((c."IdCheckIn" = e."IdCheckIn")))
     JOIN dbo."Boletos" b ON ((b."IdBoleto" = c."IdBoleto")))
     JOIN dbo."TarifasDeVuelos" t ON ((t."IdTarifaVuelo" = b."IdTarifaVuelo")));


--
-- Name: vHorariosConCruce; Type: VIEW; Schema: dbo; Owner: -
--

CREATE VIEW dbo."vHorariosConCruce" AS
 SELECT "IdHorario",
    "Nombre",
    "HoraInicio",
    "HoraFin",
    "Descripcion",
    "CreadoPor",
    "FechaCreacion",
    "ModificadoPor",
    "FechaModificacion",
    "EliminadoPor",
    "FechaEliminacion",
    "Estatus",
    (
        CASE
            WHEN ("HoraFin" < "HoraInicio") THEN 1
            ELSE 0
        END)::bit(1) AS "CruzaMedianoche"
   FROM dbo."Horarios" h;


--
-- Name: vImportesDeDetallesDeFacturas; Type: VIEW; Schema: dbo; Owner: -
--

CREATE VIEW dbo."vImportesDeDetallesDeFacturas" AS
 SELECT d."IdDetalleFactura",
    d."IdFactura",
    d."NumeroLinea",
    d."Descripcion",
    d."Cantidad",
    d."PrecioUnitario",
    d."Descuento",
    d."CreadoPor",
    d."FechaCreacion",
    d."ModificadoPor",
    d."FechaModificacion",
    d."EliminadoPor",
    d."FechaEliminacion",
    d."Estatus",
    d."BajaLogica",
    (round(((d."Cantidad" * d."PrecioUnitario") - d."Descuento"), (m."Decimales")::integer))::numeric(19,4) AS "SubtotalLinea"
   FROM ((dbo."DetallesDeFacturas" d
     JOIN dbo."Facturas" f ON ((f."IdFactura" = d."IdFactura")))
     JOIN dbo."Monedas" m ON ((m."IdMoneda" = f."IdMoneda")));


--
-- Name: vImportesDeImpuestos; Type: VIEW; Schema: dbo; Owner: -
--

CREATE VIEW dbo."vImportesDeImpuestos" AS
 SELECT i."IdImpuestoDetalleFactura",
    i."IdDetalleFactura",
    i."IdImpuesto",
    i."BaseGravable",
    i."TasaAplicada",
    i."CreadoPor",
    i."FechaCreacion",
    i."ModificadoPor",
    i."FechaModificacion",
    i."EliminadoPor",
    i."FechaEliminacion",
    i."Estatus",
    i."BajaLogica",
    (round((i."BaseGravable" * i."TasaAplicada"), (m."Decimales")::integer))::numeric(19,4) AS "Importe"
   FROM (((dbo."ImpuestosDeDetallesDeFacturas" i
     JOIN dbo."DetallesDeFacturas" d ON ((d."IdDetalleFactura" = i."IdDetalleFactura")))
     JOIN dbo."Facturas" f ON ((f."IdFactura" = d."IdFactura")))
     JOIN dbo."Monedas" m ON ((m."IdMoneda" = f."IdMoneda")));


--
-- Name: vNotasDeCreditosConTotales; Type: VIEW; Schema: dbo; Owner: -
--

CREATE VIEW dbo."vNotasDeCreditosConTotales" AS
 SELECT n."IdNotaCredito",
    n."IdFactura",
    n."Folio",
    n."FechaHoraEmision",
    n."Motivo",
    n."CreadoPor",
    n."FechaCreacion",
    n."ModificadoPor",
    n."FechaModificacion",
    n."EliminadoPor",
    n."FechaEliminacion",
    n."Estatus",
    fc."IdMoneda",
    (COALESCE(a."Total", (0)::numeric))::numeric(19,4) AS "Total"
   FROM ((dbo."NotasDeCreditos" n
     JOIN dbo."Facturas" fc ON ((fc."IdFactura" = n."IdFactura")))
     LEFT JOIN LATERAL ( SELECT sum(round(((d."Cantidad" * (f."SubtotalLinea" + COALESCE(i."ImpuestosLinea", (0)::numeric))) / NULLIF(f."Cantidad", (0)::numeric)), (m."Decimales")::integer)) AS "Total"
           FROM ((((dbo."DetallesDeNotasDeCreditos" d
             JOIN dbo."vImportesDeDetallesDeFacturas" f ON ((f."IdDetalleFactura" = d."IdDetalleFactura")))
             JOIN dbo."Facturas" ff ON ((ff."IdFactura" = f."IdFactura")))
             JOIN dbo."Monedas" m ON ((m."IdMoneda" = ff."IdMoneda")))
             LEFT JOIN LATERAL ( SELECT (sum(i_1."Importe"))::numeric(19,4) AS "ImpuestosLinea"
                   FROM dbo."vImportesDeImpuestos" i_1
                  WHERE ((i_1."IdDetalleFactura" = f."IdDetalleFactura") AND (i_1."BajaLogica" = false))) i ON (true))
          WHERE ((d."IdNotaCredito" = n."IdNotaCredito") AND (d."BajaLogica" = false))) a ON (true));


--
-- Name: vReservasDeEstacionamientosConTotales; Type: VIEW; Schema: dbo; Owner: -
--

CREATE VIEW dbo."vReservasDeEstacionamientosConTotales" AS
 SELECT r."IdReservaEstacionamiento",
    r."IdPasajero",
    r."IdTarifaEstacionamiento",
    r."IdReservaAgencia",
    r."FechaHoraReserva",
    r."EntradaPrevista",
    r."SalidaPrevista",
    r."EstadoReserva",
    r."UnidadesCobradas",
    r."PrecioUnitarioPactado",
    r."CreadoPor",
    r."FechaCreacion",
    r."ModificadoPor",
    r."FechaModificacion",
    r."EliminadoPor",
    r."FechaEliminacion",
    r."Estatus",
    r."BajaLogica",
    t."IdEstacionamiento",
    t."IdMoneda",
    (round((r."UnidadesCobradas" * r."PrecioUnitarioPactado"), (m."Decimales")::integer))::numeric(19,4) AS "Total"
   FROM ((dbo."ReservasDeEstacionamientos" r
     JOIN dbo."TarifasDeEstacionamientos" t ON ((t."IdTarifaEstacionamiento" = r."IdTarifaEstacionamiento")))
     JOIN dbo."Monedas" m ON ((m."IdMoneda" = t."IdMoneda")));


--
-- Name: vReservasDeTransportesConTotales; Type: VIEW; Schema: dbo; Owner: -
--

CREATE VIEW dbo."vReservasDeTransportesConTotales" AS
 SELECT r."IdReservaTransporte",
    r."IdPasajero",
    r."IdServicioTransporte",
    r."IdTarifaTransporte",
    r."IdReservaAgencia",
    r."FechaHoraReserva",
    r."CantidadPasajeros",
    r."EstadoReserva",
    r."PrecioUnitarioPactado",
    r."CreadoPor",
    r."FechaCreacion",
    r."ModificadoPor",
    r."FechaModificacion",
    r."EliminadoPor",
    r."FechaEliminacion",
    r."Estatus",
    r."BajaLogica",
    t."IdMoneda",
    (round(((r."CantidadPasajeros")::numeric * r."PrecioUnitarioPactado"), (m."Decimales")::integer))::numeric(19,4) AS "Total"
   FROM ((dbo."ReservasDeTransportes" r
     JOIN dbo."TarifasDeTransportes" t ON ((t."IdTarifaTransporte" = r."IdTarifaTransporte")))
     JOIN dbo."Monedas" m ON ((m."IdMoneda" = t."IdMoneda")));


--
-- Name: vReservasDeAgenciasConTotales; Type: VIEW; Schema: dbo; Owner: -
--

CREATE VIEW dbo."vReservasDeAgenciasConTotales" AS
 SELECT a."IdReservaAgencia",
    a."IdPasajero",
    a."IdAgenteViaje",
    a."IdPaqueteViaje",
    a."Folio",
    a."FechaHoraReserva",
    a."EstadoReserva",
    a."IdMoneda",
    a."CreadoPor",
    a."FechaCreacion",
    a."ModificadoPor",
    a."FechaModificacion",
    a."EliminadoPor",
    a."FechaEliminacion",
    a."Estatus",
    ((((COALESCE(v."Total", (0)::numeric))::numeric(19,4) + (COALESCE(e."Total", (0)::numeric))::numeric(19,4)) + (COALESCE(t."Total", (0)::numeric))::numeric(19,4)))::numeric(19,4) AS "Total"
   FROM (((dbo."ReservasDeAgencias" a
     LEFT JOIN LATERAL ( SELECT sum(round(((d."Cantidad")::numeric * d."PrecioUnitario"), (m."Decimales")::integer)) AS "Total"
           FROM ((dbo."DetallesDeReservas" d
             JOIN dbo."ReservasDeAgencias" aa ON ((aa."IdReservaAgencia" = d."IdReservaAgencia")))
             JOIN dbo."Monedas" m ON ((m."IdMoneda" = aa."IdMoneda")))
          WHERE ((d."IdReservaAgencia" = a."IdReservaAgencia") AND (d."BajaLogica" = false))) v ON (true))
     LEFT JOIN LATERAL ( SELECT sum(d."Total") AS "Total"
           FROM dbo."vReservasDeEstacionamientosConTotales" d
          WHERE ((d."IdReservaAgencia" = a."IdReservaAgencia") AND (d."BajaLogica" = false))) e ON (true))
     LEFT JOIN LATERAL ( SELECT sum(d."Total") AS "Total"
           FROM dbo."vReservasDeTransportesConTotales" d
          WHERE ((d."IdReservaAgencia" = a."IdReservaAgencia") AND (d."BajaLogica" = false))) t ON (true));


--
-- Name: vTotalesDeFacturas; Type: VIEW; Schema: dbo; Owner: -
--

CREATE VIEW dbo."vTotalesDeFacturas" AS
 WITH netos AS (
         SELECT "vImportesDeDetallesDeFacturas"."IdFactura",
            (sum("vImportesDeDetallesDeFacturas"."SubtotalLinea"))::numeric(19,4) AS "Subtotal"
           FROM dbo."vImportesDeDetallesDeFacturas"
          WHERE ("vImportesDeDetallesDeFacturas"."BajaLogica" = false)
          GROUP BY "vImportesDeDetallesDeFacturas"."IdFactura"
        ), impuestos AS (
         SELECT d."IdFactura",
            (sum(i_1."Importe"))::numeric(19,4) AS "TotalImpuestos"
           FROM (dbo."vImportesDeImpuestos" i_1
             JOIN dbo."DetallesDeFacturas" d ON ((d."IdDetalleFactura" = i_1."IdDetalleFactura")))
          WHERE ((i_1."BajaLogica" = false) AND (d."BajaLogica" = false))
          GROUP BY d."IdFactura"
        )
 SELECT f."IdFactura",
    f."IdDatosFiscales",
    f."Folio",
    f."FechaHoraEmision",
    f."IdMoneda",
    f."IdVenta",
    f."CreadoPor",
    f."FechaCreacion",
    f."ModificadoPor",
    f."FechaModificacion",
    f."EliminadoPor",
    f."FechaEliminacion",
    f."Estatus",
    (COALESCE(n."Subtotal", (0)::numeric))::numeric(19,4) AS "Subtotal",
    (COALESCE(i."TotalImpuestos", (0)::numeric))::numeric(19,4) AS "TotalImpuestos",
    ((COALESCE(n."Subtotal", (0)::numeric) + COALESCE(i."TotalImpuestos", (0)::numeric)))::numeric(19,4) AS "Total"
   FROM ((dbo."Facturas" f
     LEFT JOIN netos n ON ((n."IdFactura" = f."IdFactura")))
     LEFT JOIN impuestos i ON ((i."IdFactura" = f."IdFactura")));


--
-- Name: vVentasFacturadas; Type: VIEW; Schema: dbo; Owner: -
--

CREATE VIEW dbo."vVentasFacturadas" AS
 SELECT v."IdVenta",
    v."IdCliente",
    v."FechaHoraVenta",
    v."EstadoVenta",
    v."CreadoPor",
    v."FechaCreacion",
    v."ModificadoPor",
    v."FechaModificacion",
    v."EliminadoPor",
    v."FechaEliminacion",
    v."Estatus",
    b."IdVentaBoleto",
    p."IdVentaProducto",
    b."IdVuelo",
    b."IdPago",
        CASE
            WHEN (NOT (b."IdVentaBoleto" IS NULL)) THEN 'BOLETOS'::text
            WHEN (NOT (p."IdVentaProducto" IS NULL)) THEN 'PRODUCTOS'::text
            ELSE NULL::text
        END AS "TipoVenta",
    f."IdFactura",
    f."IdMoneda",
    m."CodigoISO3" AS "Moneda",
    f."Subtotal",
    f."TotalImpuestos",
    f."Total"
   FROM ((((dbo."Ventas" v
     LEFT JOIN dbo."VentasDeBoletos" b ON ((b."IdVenta" = v."IdVenta")))
     LEFT JOIN dbo."VentasDeProductos" p ON ((p."IdVenta" = v."IdVenta")))
     LEFT JOIN dbo."vTotalesDeFacturas" f ON ((f."IdVenta" = v."IdVenta")))
     LEFT JOIN dbo."Monedas" m ON ((m."IdMoneda" = f."IdMoneda")));


--
-- Name: AbonosDeEstacionamientos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."AbonosDeEstacionamientos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: AccesosDeEstacionamientos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."AccesosDeEstacionamientos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Aduanas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Aduanas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Aerolineas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Aerolineas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Aeropuertos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Aeropuertos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: AgenciasDeViajes a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."AgenciasDeViajes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: AgentesDeViajes a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."AgentesDeViajes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Aseguradoras a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Aseguradoras" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Asientos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Asientos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: AsignacionesDePuertas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."AsignacionesDePuertas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: AutorizacionesDeTransportes a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."AutorizacionesDeTransportes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Aviones a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Aviones" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Boletos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Boletos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: CheckIns a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."CheckIns" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Ciudades a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Ciudades" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: ClasesDeVuelos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."ClasesDeVuelos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Clientes a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Clientes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: CodigosPostales a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."CodigosPostales" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: ComisionesDeAgencias a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."ComisionesDeAgencias" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: ComprasDeProductos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."ComprasDeProductos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Conductores a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Conductores" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: ContratosDeTelecomunicaciones a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."ContratosDeTelecomunicaciones" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: ConveniosDeAgenciasConAerolineas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."ConveniosDeAgenciasConAerolineas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: ConveniosDeEstacionamientos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."ConveniosDeEstacionamientos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: ConveniosDeTransportes a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."ConveniosDeTransportes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: CredencialesDeEmpleados a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."CredencialesDeEmpleados" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: DatosFiscales a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."DatosFiscales" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: DefinicionesDePermisos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."DefinicionesDePermisos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Departamentos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Departamentos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: DepartamentosPuestos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."DepartamentosPuestos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: DetallesDeComprasDeProductos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."DetallesDeComprasDeProductos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: DetallesDeFacturas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."DetallesDeFacturas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: DetallesDeNotasDeCreditos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."DetallesDeNotasDeCreditos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: DetallesDePedidos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."DetallesDePedidos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: DetallesDeReservas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."DetallesDeReservas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: DetallesDeVentasDeProductos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."DetallesDeVentasDeProductos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: DiasDeSemanas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."DiasDeSemanas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Documentaciones a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Documentaciones" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Empleados a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Empleados" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: EmpleadosPuestos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."EmpleadosPuestos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Equipajes a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Equipajes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Escalas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Escalas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Estacionamientos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Estacionamientos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Estados a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Estados" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Facturas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Facturas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: FiltrosDeSeguridad a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."FiltrosDeSeguridad" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Horarios a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Horarios" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: HorariosDias a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."HorariosDias" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: IdentificacionesDePasajeros a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."IdentificacionesDePasajeros" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Impuestos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Impuestos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: ImpuestosDeDetallesDeFacturas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."ImpuestosDeDetallesDeFacturas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: LineasTelefonicas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."LineasTelefonicas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Llamadas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Llamadas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Migraciones a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Migraciones" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Monedas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Monedas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: MotivosDeViajes a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."MotivosDeViajes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: NotasDeCreditos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."NotasDeCreditos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: OperacionesDeAerolineasEnTerminales a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."OperacionesDeAerolineasEnTerminales" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Pagos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Pagos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Paises a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Paises" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: PaquetesDeViajes a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."PaquetesDeViajes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: ParadasDeTransportes a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."ParadasDeTransportes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Pasajeros a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Pasajeros" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Permisos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Permisos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Pistas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Pistas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: PoliticasDeAccesos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."PoliticasDeAccesos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: PolizasDeSeguros a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."PolizasDeSeguros" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Productos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Productos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Proveedores a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Proveedores" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Puertas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Puertas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Puestos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Puestos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: PuntosDeAcceso a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."PuntosDeAcceso" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: RedesDeInternet a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."RedesDeInternet" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: RegistrosDeAccesos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."RegistrosDeAccesos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: ReservasDeAgencias a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."ReservasDeAgencias" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: ReservasDeEstacionamientos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."ReservasDeEstacionamientos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: ReservasDeTransportes a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."ReservasDeTransportes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Roles a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Roles" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: RutasDeTransportes a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."RutasDeTransportes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Salas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Salas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: ServiciosDeTransportes a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."ServiciosDeTransportes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: SesionesDeInternet a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."SesionesDeInternet" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Sucursales a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Sucursales" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: TarifasDeEstacionamientos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."TarifasDeEstacionamientos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: TarifasDeTransportes a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."TarifasDeTransportes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: TarifasDeVuelos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."TarifasDeVuelos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Telefonos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Telefonos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Terminales a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Terminales" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Tiendas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Tiendas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: TiposDeAseguradoras a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeAseguradoras" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: TiposDeAsientos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeAsientos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: TiposDeCheckIns a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeCheckIns" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: TiposDeClientes a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeClientes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: TiposDeDocumentaciones a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeDocumentaciones" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: TiposDeEquipajes a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeEquipajes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: TiposDeEstacionamientos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeEstacionamientos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: TiposDeIdentificaciones a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeIdentificaciones" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: TiposDePagos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDePagos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: TiposDeProductos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeProductos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: TiposDeProveedores a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeProveedores" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: TiposDeTiendas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeTiendas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: TiposDeTransportes a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeTransportes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Transportes a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Transportes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Tripulaciones a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Tripulaciones" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: UsosDeEstacionamientos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."UsosDeEstacionamientos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Usuarios a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Usuarios" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Ventas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Ventas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: VentasDeBoletos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."VentasDeBoletos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: VentasDeProductos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."VentasDeProductos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: Vuelos a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."Vuelos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: ZonasRestringidas a_bloquear; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER a_bloquear BEFORE INSERT OR DELETE OR UPDATE ON dbo."ZonasRestringidas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.bloquear_escrituras();


--
-- Name: AbonosDeEstacionamientos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."AbonosDeEstacionamientos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdAbonoEstacionamiento');


--
-- Name: AccesosDeEstacionamientos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."AccesosDeEstacionamientos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdAccesoEstacionamiento');


--
-- Name: Aduanas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Aduanas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdAduana');


--
-- Name: Aerolineas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Aerolineas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdAerolinea');


--
-- Name: Aeropuertos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Aeropuertos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdAeropuerto');


--
-- Name: AgenciasDeViajes b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."AgenciasDeViajes" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdAgenciaViaje');


--
-- Name: AgentesDeViajes b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."AgentesDeViajes" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdAgenteViaje');


--
-- Name: Aseguradoras b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Aseguradoras" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdAseguradora');


--
-- Name: Asientos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Asientos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdAsiento');


--
-- Name: AsignacionesDePuertas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."AsignacionesDePuertas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdAsignacionPuerta');


--
-- Name: AutorizacionesDeTransportes b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."AutorizacionesDeTransportes" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdAutorizacionTransporte');


--
-- Name: Aviones b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Aviones" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdAvion');


--
-- Name: Boletos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Boletos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdBoleto');


--
-- Name: CheckIns b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."CheckIns" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdCheckIn');


--
-- Name: Ciudades b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Ciudades" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdCiudad');


--
-- Name: ClasesDeVuelos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."ClasesDeVuelos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdClaseVuelo');


--
-- Name: Clientes b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Clientes" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdCliente');


--
-- Name: CodigosPostales b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."CodigosPostales" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdCodigoPostal');


--
-- Name: ComisionesDeAgencias b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."ComisionesDeAgencias" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdComisionAgencia');


--
-- Name: ComprasDeProductos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."ComprasDeProductos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdCompraProducto');


--
-- Name: Conductores b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Conductores" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdConductor');


--
-- Name: ContratosDeTelecomunicaciones b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."ContratosDeTelecomunicaciones" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdContratoTelecomunicaciones');


--
-- Name: ConveniosDeAgenciasConAerolineas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."ConveniosDeAgenciasConAerolineas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdConvenioAgenciaAerolinea');


--
-- Name: ConveniosDeEstacionamientos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."ConveniosDeEstacionamientos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdConvenioEstacionamiento');


--
-- Name: ConveniosDeTransportes b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."ConveniosDeTransportes" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdConvenioTransporte');


--
-- Name: CredencialesDeEmpleados b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."CredencialesDeEmpleados" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdCredencialEmpleado');


--
-- Name: DatosFiscales b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."DatosFiscales" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdDatosFiscales');


--
-- Name: DefinicionesDePermisos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."DefinicionesDePermisos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdDefinicionPermiso');


--
-- Name: Departamentos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Departamentos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdDepartamento');


--
-- Name: DepartamentosPuestos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."DepartamentosPuestos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdDepartamentoPuesto');


--
-- Name: DetallesDeComprasDeProductos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."DetallesDeComprasDeProductos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdDetalleCompraProducto');


--
-- Name: DetallesDeFacturas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."DetallesDeFacturas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdDetalleFactura');


--
-- Name: DetallesDeNotasDeCreditos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."DetallesDeNotasDeCreditos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdDetalleNotaCredito');


--
-- Name: DetallesDePedidos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."DetallesDePedidos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdDetallePedido');


--
-- Name: DetallesDeReservas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."DetallesDeReservas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdDetalleReserva');


--
-- Name: DetallesDeVentasDeProductos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."DetallesDeVentasDeProductos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdDetalleVentaProducto');


--
-- Name: DiasDeSemanas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."DiasDeSemanas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdDiaSemana');


--
-- Name: Documentaciones b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Documentaciones" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdDocumentacion');


--
-- Name: Empleados b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Empleados" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdEmpleado');


--
-- Name: EmpleadosPuestos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."EmpleadosPuestos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdEmpleadoPuesto');


--
-- Name: Equipajes b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Equipajes" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdEquipaje');


--
-- Name: Escalas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Escalas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdEscala');


--
-- Name: Estacionamientos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Estacionamientos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdEstacionamiento');


--
-- Name: Estados b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Estados" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdEstado');


--
-- Name: Facturas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Facturas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdFactura');


--
-- Name: FiltrosDeSeguridad b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."FiltrosDeSeguridad" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdFiltroSeguridad');


--
-- Name: Horarios b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Horarios" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdHorario');


--
-- Name: HorariosDias b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."HorariosDias" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdHorarioDia');


--
-- Name: IdentificacionesDePasajeros b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."IdentificacionesDePasajeros" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdIdentificacionPasajero');


--
-- Name: Impuestos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Impuestos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdImpuesto');


--
-- Name: ImpuestosDeDetallesDeFacturas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."ImpuestosDeDetallesDeFacturas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdImpuestoDetalleFactura');


--
-- Name: LineasTelefonicas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."LineasTelefonicas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdLineaTelefonica');


--
-- Name: Llamadas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Llamadas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdLlamada');


--
-- Name: Migraciones b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Migraciones" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdMigracion');


--
-- Name: Monedas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Monedas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdMoneda');


--
-- Name: MotivosDeViajes b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."MotivosDeViajes" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdMotivoViaje');


--
-- Name: NotasDeCreditos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."NotasDeCreditos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdNotaCredito');


--
-- Name: OperacionesDeAerolineasEnTerminales b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."OperacionesDeAerolineasEnTerminales" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdOperacion');


--
-- Name: Pagos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Pagos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdPago');


--
-- Name: Paises b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Paises" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdPais');


--
-- Name: PaquetesDeViajes b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."PaquetesDeViajes" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdPaqueteViaje');


--
-- Name: ParadasDeTransportes b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."ParadasDeTransportes" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdParadaTransporte');


--
-- Name: Pasajeros b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Pasajeros" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdPasajero');


--
-- Name: Permisos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Permisos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdPermiso');


--
-- Name: Pistas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Pistas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdPista');


--
-- Name: PoliticasDeAccesos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."PoliticasDeAccesos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdPoliticaAcceso');


--
-- Name: PolizasDeSeguros b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."PolizasDeSeguros" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdPolizaSeguro');


--
-- Name: Productos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Productos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdProducto');


--
-- Name: Proveedores b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Proveedores" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdProveedor');


--
-- Name: Puertas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Puertas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdPuerta');


--
-- Name: Puestos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Puestos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdPuesto');


--
-- Name: PuntosDeAcceso b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."PuntosDeAcceso" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdPuntoAcceso');


--
-- Name: RedesDeInternet b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."RedesDeInternet" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdRedInternet');


--
-- Name: RegistrosDeAccesos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."RegistrosDeAccesos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdRegistroAcceso');


--
-- Name: ReservasDeAgencias b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."ReservasDeAgencias" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdReservaAgencia');


--
-- Name: ReservasDeEstacionamientos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."ReservasDeEstacionamientos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdReservaEstacionamiento');


--
-- Name: ReservasDeTransportes b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."ReservasDeTransportes" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdReservaTransporte');


--
-- Name: Roles b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Roles" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdRol');


--
-- Name: RutasDeTransportes b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."RutasDeTransportes" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdRutaTransporte');


--
-- Name: Salas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Salas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdSala');


--
-- Name: ServiciosDeTransportes b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."ServiciosDeTransportes" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdServicioTransporte');


--
-- Name: SesionesDeInternet b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."SesionesDeInternet" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdSesionInternet');


--
-- Name: Sucursales b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Sucursales" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdSucursal');


--
-- Name: TarifasDeEstacionamientos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."TarifasDeEstacionamientos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTarifaEstacionamiento');


--
-- Name: TarifasDeTransportes b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."TarifasDeTransportes" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTarifaTransporte');


--
-- Name: TarifasDeVuelos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."TarifasDeVuelos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTarifaVuelo');


--
-- Name: Telefonos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Telefonos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTelefono');


--
-- Name: Terminales b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Terminales" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTerminal');


--
-- Name: Tiendas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Tiendas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTienda');


--
-- Name: TiposDeAseguradoras b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeAseguradoras" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTipoAseguradora');


--
-- Name: TiposDeAsientos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeAsientos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTipoAsiento');


--
-- Name: TiposDeCheckIns b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeCheckIns" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTipoCheckIn');


--
-- Name: TiposDeClientes b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeClientes" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTipoCliente');


--
-- Name: TiposDeDocumentaciones b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeDocumentaciones" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTipoDocumentacion');


--
-- Name: TiposDeEquipajes b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeEquipajes" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTipoEquipaje');


--
-- Name: TiposDeEstacionamientos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeEstacionamientos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTipoEstacionamiento');


--
-- Name: TiposDeIdentificaciones b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeIdentificaciones" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTipoIdentificacion');


--
-- Name: TiposDePagos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDePagos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTipoPago');


--
-- Name: TiposDeProductos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeProductos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTipoProducto');


--
-- Name: TiposDeProveedores b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeProveedores" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTipoProveedor');


--
-- Name: TiposDeTiendas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeTiendas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTipoTienda');


--
-- Name: TiposDeTransportes b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."TiposDeTransportes" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTipoTransporte');


--
-- Name: Transportes b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Transportes" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTransporte');


--
-- Name: Tripulaciones b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Tripulaciones" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdTripulacion');


--
-- Name: UsosDeEstacionamientos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."UsosDeEstacionamientos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdUsoEstacionamiento');


--
-- Name: Usuarios b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Usuarios" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdUsuario');


--
-- Name: Ventas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Ventas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdVenta');


--
-- Name: VentasDeBoletos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."VentasDeBoletos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdVentaBoleto');


--
-- Name: VentasDeProductos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."VentasDeProductos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdVentaProducto');


--
-- Name: Vuelos b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."Vuelos" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdVuelo');


--
-- Name: ZonasRestringidas b_preparar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER b_preparar BEFORE INSERT OR DELETE OR UPDATE ON dbo."ZonasRestringidas" FOR EACH ROW EXECUTE FUNCTION dbo.preparar_auditoria('IdZonaRestringida');


--
-- Name: AbonosDeEstacionamientos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."AbonosDeEstacionamientos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdAbonoEstacionamiento');


--
-- Name: AccesosDeEstacionamientos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."AccesosDeEstacionamientos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdAccesoEstacionamiento');


--
-- Name: Aduanas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Aduanas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdAduana');


--
-- Name: Aerolineas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Aerolineas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdAerolinea');


--
-- Name: Aeropuertos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Aeropuertos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdAeropuerto');


--
-- Name: AgenciasDeViajes c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."AgenciasDeViajes" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdAgenciaViaje');


--
-- Name: AgentesDeViajes c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."AgentesDeViajes" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdAgenteViaje');


--
-- Name: Aseguradoras c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Aseguradoras" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdAseguradora');


--
-- Name: Asientos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Asientos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdAsiento');


--
-- Name: AsignacionesDePuertas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."AsignacionesDePuertas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdAsignacionPuerta');


--
-- Name: AutorizacionesDeTransportes c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."AutorizacionesDeTransportes" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdAutorizacionTransporte');


--
-- Name: Aviones c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Aviones" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdAvion');


--
-- Name: Boletos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Boletos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdBoleto');


--
-- Name: CheckIns c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."CheckIns" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdCheckIn');


--
-- Name: Ciudades c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Ciudades" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdCiudad');


--
-- Name: ClasesDeVuelos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."ClasesDeVuelos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdClaseVuelo');


--
-- Name: Clientes c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Clientes" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdCliente');


--
-- Name: CodigosPostales c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."CodigosPostales" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdCodigoPostal');


--
-- Name: ComisionesDeAgencias c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."ComisionesDeAgencias" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdComisionAgencia');


--
-- Name: ComprasDeProductos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."ComprasDeProductos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdCompraProducto');


--
-- Name: Conductores c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Conductores" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdConductor');


--
-- Name: ContratosDeTelecomunicaciones c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."ContratosDeTelecomunicaciones" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdContratoTelecomunicaciones');


--
-- Name: ConveniosDeAgenciasConAerolineas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."ConveniosDeAgenciasConAerolineas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdConvenioAgenciaAerolinea');


--
-- Name: ConveniosDeEstacionamientos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."ConveniosDeEstacionamientos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdConvenioEstacionamiento');


--
-- Name: ConveniosDeTransportes c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."ConveniosDeTransportes" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdConvenioTransporte');


--
-- Name: CredencialesDeEmpleados c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."CredencialesDeEmpleados" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdCredencialEmpleado');


--
-- Name: DatosFiscales c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."DatosFiscales" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdDatosFiscales');


--
-- Name: DefinicionesDePermisos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."DefinicionesDePermisos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdDefinicionPermiso');


--
-- Name: Departamentos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Departamentos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdDepartamento');


--
-- Name: DepartamentosPuestos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."DepartamentosPuestos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdDepartamentoPuesto');


--
-- Name: DetallesDeComprasDeProductos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."DetallesDeComprasDeProductos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdDetalleCompraProducto');


--
-- Name: DetallesDeFacturas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."DetallesDeFacturas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdDetalleFactura');


--
-- Name: DetallesDeNotasDeCreditos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."DetallesDeNotasDeCreditos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdDetalleNotaCredito');


--
-- Name: DetallesDePedidos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."DetallesDePedidos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdDetallePedido');


--
-- Name: DetallesDeReservas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."DetallesDeReservas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdDetalleReserva');


--
-- Name: DetallesDeVentasDeProductos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."DetallesDeVentasDeProductos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdDetalleVentaProducto');


--
-- Name: DiasDeSemanas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."DiasDeSemanas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdDiaSemana');


--
-- Name: Documentaciones c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Documentaciones" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdDocumentacion');


--
-- Name: Empleados c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Empleados" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdEmpleado');


--
-- Name: EmpleadosPuestos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."EmpleadosPuestos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdEmpleadoPuesto');


--
-- Name: Equipajes c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Equipajes" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdEquipaje');


--
-- Name: Escalas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Escalas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdEscala');


--
-- Name: Estacionamientos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Estacionamientos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdEstacionamiento');


--
-- Name: Estados c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Estados" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdEstado');


--
-- Name: Facturas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Facturas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdFactura');


--
-- Name: FiltrosDeSeguridad c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."FiltrosDeSeguridad" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdFiltroSeguridad');


--
-- Name: Horarios c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Horarios" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdHorario');


--
-- Name: HorariosDias c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."HorariosDias" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdHorarioDia');


--
-- Name: IdentificacionesDePasajeros c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."IdentificacionesDePasajeros" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdIdentificacionPasajero');


--
-- Name: Impuestos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Impuestos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdImpuesto');


--
-- Name: ImpuestosDeDetallesDeFacturas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."ImpuestosDeDetallesDeFacturas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdImpuestoDetalleFactura');


--
-- Name: LineasTelefonicas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."LineasTelefonicas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdLineaTelefonica');


--
-- Name: Llamadas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Llamadas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdLlamada');


--
-- Name: Migraciones c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Migraciones" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdMigracion');


--
-- Name: Monedas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Monedas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdMoneda');


--
-- Name: MotivosDeViajes c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."MotivosDeViajes" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdMotivoViaje');


--
-- Name: NotasDeCreditos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."NotasDeCreditos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdNotaCredito');


--
-- Name: OperacionesDeAerolineasEnTerminales c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."OperacionesDeAerolineasEnTerminales" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdOperacion');


--
-- Name: Pagos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Pagos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdPago');


--
-- Name: Paises c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Paises" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdPais');


--
-- Name: PaquetesDeViajes c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."PaquetesDeViajes" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdPaqueteViaje');


--
-- Name: ParadasDeTransportes c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."ParadasDeTransportes" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdParadaTransporte');


--
-- Name: Pasajeros c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Pasajeros" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdPasajero');


--
-- Name: Permisos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Permisos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdPermiso');


--
-- Name: Pistas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Pistas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdPista');


--
-- Name: PoliticasDeAccesos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."PoliticasDeAccesos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdPoliticaAcceso');


--
-- Name: PolizasDeSeguros c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."PolizasDeSeguros" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdPolizaSeguro');


--
-- Name: Productos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Productos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdProducto');


--
-- Name: Proveedores c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Proveedores" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdProveedor');


--
-- Name: Puertas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Puertas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdPuerta');


--
-- Name: Puestos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Puestos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdPuesto');


--
-- Name: PuntosDeAcceso c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."PuntosDeAcceso" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdPuntoAcceso');


--
-- Name: RedesDeInternet c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."RedesDeInternet" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdRedInternet');


--
-- Name: RegistrosDeAccesos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."RegistrosDeAccesos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdRegistroAcceso');


--
-- Name: ReservasDeAgencias c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."ReservasDeAgencias" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdReservaAgencia');


--
-- Name: ReservasDeEstacionamientos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."ReservasDeEstacionamientos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdReservaEstacionamiento');


--
-- Name: ReservasDeTransportes c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."ReservasDeTransportes" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdReservaTransporte');


--
-- Name: Roles c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Roles" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdRol');


--
-- Name: RutasDeTransportes c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."RutasDeTransportes" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdRutaTransporte');


--
-- Name: Salas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Salas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdSala');


--
-- Name: ServiciosDeTransportes c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."ServiciosDeTransportes" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdServicioTransporte');


--
-- Name: SesionesDeInternet c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."SesionesDeInternet" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdSesionInternet');


--
-- Name: Sucursales c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Sucursales" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdSucursal');


--
-- Name: TarifasDeEstacionamientos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."TarifasDeEstacionamientos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTarifaEstacionamiento');


--
-- Name: TarifasDeTransportes c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."TarifasDeTransportes" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTarifaTransporte');


--
-- Name: TarifasDeVuelos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."TarifasDeVuelos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTarifaVuelo');


--
-- Name: Telefonos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Telefonos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTelefono');


--
-- Name: Terminales c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Terminales" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTerminal');


--
-- Name: Tiendas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Tiendas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTienda');


--
-- Name: TiposDeAseguradoras c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."TiposDeAseguradoras" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTipoAseguradora');


--
-- Name: TiposDeAsientos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."TiposDeAsientos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTipoAsiento');


--
-- Name: TiposDeCheckIns c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."TiposDeCheckIns" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTipoCheckIn');


--
-- Name: TiposDeClientes c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."TiposDeClientes" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTipoCliente');


--
-- Name: TiposDeDocumentaciones c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."TiposDeDocumentaciones" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTipoDocumentacion');


--
-- Name: TiposDeEquipajes c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."TiposDeEquipajes" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTipoEquipaje');


--
-- Name: TiposDeEstacionamientos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."TiposDeEstacionamientos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTipoEstacionamiento');


--
-- Name: TiposDeIdentificaciones c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."TiposDeIdentificaciones" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTipoIdentificacion');


--
-- Name: TiposDePagos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."TiposDePagos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTipoPago');


--
-- Name: TiposDeProductos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."TiposDeProductos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTipoProducto');


--
-- Name: TiposDeProveedores c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."TiposDeProveedores" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTipoProveedor');


--
-- Name: TiposDeTiendas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."TiposDeTiendas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTipoTienda');


--
-- Name: TiposDeTransportes c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."TiposDeTransportes" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTipoTransporte');


--
-- Name: Transportes c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Transportes" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTransporte');


--
-- Name: Tripulaciones c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Tripulaciones" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdTripulacion');


--
-- Name: UsosDeEstacionamientos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."UsosDeEstacionamientos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdUsoEstacionamiento');


--
-- Name: Usuarios c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Usuarios" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdUsuario');


--
-- Name: Ventas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Ventas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdVenta');


--
-- Name: VentasDeBoletos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."VentasDeBoletos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdVentaBoleto');


--
-- Name: VentasDeProductos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."VentasDeProductos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdVentaProducto');


--
-- Name: Vuelos c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."Vuelos" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdVuelo');


--
-- Name: ZonasRestringidas c_auditar; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER c_auditar AFTER INSERT OR UPDATE ON dbo."ZonasRestringidas" FOR EACH ROW EXECUTE FUNCTION dbo.auditar_fila('IdZonaRestringida');


--
-- Name: Facturas d_moneda; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER d_moneda BEFORE UPDATE ON dbo."Facturas" FOR EACH ROW EXECUTE FUNCTION dbo.monedas_historicas();


--
-- Name: Monedas d_moneda; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER d_moneda BEFORE UPDATE ON dbo."Monedas" FOR EACH ROW EXECUTE FUNCTION dbo.monedas_historicas();


--
-- Name: TarifasDeEstacionamientos d_moneda; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER d_moneda BEFORE UPDATE ON dbo."TarifasDeEstacionamientos" FOR EACH ROW EXECUTE FUNCTION dbo.monedas_historicas();


--
-- Name: TarifasDeTransportes d_moneda; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER d_moneda BEFORE UPDATE ON dbo."TarifasDeTransportes" FOR EACH ROW EXECUTE FUNCTION dbo.monedas_historicas();


--
-- Name: Asientos z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."Asientos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: AsignacionesDePuertas z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."AsignacionesDePuertas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: Boletos z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."Boletos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: CheckIns z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."CheckIns" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: DetallesDeFacturas z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."DetallesDeFacturas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: DetallesDeNotasDeCreditos z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."DetallesDeNotasDeCreditos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: DetallesDeVentasDeProductos z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."DetallesDeVentasDeProductos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: Facturas z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."Facturas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: IdentificacionesDePasajeros z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."IdentificacionesDePasajeros" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: NotasDeCreditos z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."NotasDeCreditos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: Pagos z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."Pagos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: PoliticasDeAccesos z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."PoliticasDeAccesos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: Puertas z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."Puertas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: PuntosDeAcceso z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."PuntosDeAcceso" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: ReservasDeAgencias z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."ReservasDeAgencias" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: ReservasDeEstacionamientos z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."ReservasDeEstacionamientos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: ReservasDeTransportes z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."ReservasDeTransportes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: Salas z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."Salas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: ServiciosDeTransportes z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."ServiciosDeTransportes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: SesionesDeInternet z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."SesionesDeInternet" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: TarifasDeEstacionamientos z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."TarifasDeEstacionamientos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: TarifasDeTransportes z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."TarifasDeTransportes" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: TarifasDeVuelos z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."TarifasDeVuelos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: Terminales z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."Terminales" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: Ventas z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."Ventas" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: VentasDeBoletos z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."VentasDeBoletos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: VentasDeProductos z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."VentasDeProductos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


--
-- Name: Vuelos z_integridad; Type: TRIGGER; Schema: dbo; Owner: -
--

CREATE TRIGGER z_integridad AFTER INSERT OR DELETE OR UPDATE ON dbo."Vuelos" FOR EACH STATEMENT EXECUTE FUNCTION dbo.comprobar_reglas();


COMMIT;
