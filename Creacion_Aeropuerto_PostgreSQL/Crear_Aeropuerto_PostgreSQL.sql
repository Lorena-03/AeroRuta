-- AeroRuta | Creación de la base de datos PostgreSQL Aeropuerto
-- Ejecutar con psql conectado inicialmente a postgres.
-- El script crea una base nueva y carga solamente su estructura.
\set ON_ERROR_STOP on

--
-- PostgreSQL database dump
--

\restrict rD4hWCbaPp4fxH4ZilMyMRaueYopJtDbcjBYgTV1G5MGUO9IlwDRREFJqnt1ZMt

-- Dumped from database version 18.7
-- Dumped by pg_dump version 18.7

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: Aeropuerto; Type: DATABASE; Schema: -; Owner: -
--

CREATE DATABASE "Aeropuerto" WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'Spanish_Spain.1252';


\unrestrict rD4hWCbaPp4fxH4ZilMyMRaueYopJtDbcjBYgTV1G5MGUO9IlwDRREFJqnt1ZMt
\connect "Aeropuerto"
\restrict rD4hWCbaPp4fxH4ZilMyMRaueYopJtDbcjBYgTV1G5MGUO9IlwDRREFJqnt1ZMt

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: dbo; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA dbo;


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
-- Name: AbonosDeEstacionamientos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."AbonosDeEstacionamientos" (
    "IdAbonoEstacionamiento" integer NOT NULL,
    "IdPasajero" integer NOT NULL,
    "IdEstacionamiento" integer NOT NULL,
    "FechaInicio" date NOT NULL,
    "FechaFin" date NOT NULL,
    "Importe" numeric(19,4) NOT NULL,
    "NumeroAbono" character varying(40) NOT NULL,
    "IdMoneda" integer NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "AbonosDeEstacionamientos_Importe_check" CHECK (("Importe" >= (0)::numeric)),
    CONSTRAINT ck_auditoria_52 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "AbonosDeEstacionamientos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."AbonosDeEstacionamientos" IS 'Conexiones confirmadas con Pasajeros y Estacionamientos; no tiene FK a ReservasDeEstacionamientos. REVISAR sus cardinalidades 1:N propuestas.';


--
-- Name: AbonosDeEstacionamientos_IdAbonoEstacionamiento_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."AbonosDeEstacionamientos" ALTER COLUMN "IdAbonoEstacionamiento" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."AbonosDeEstacionamientos_IdAbonoEstacionamiento_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: AccesosDeEstacionamientos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."AccesosDeEstacionamientos" (
    "IdAccesoEstacionamiento" integer NOT NULL,
    "IdEstacionamiento" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "TipoAcceso" character varying(20) NOT NULL,
    "Ubicacion" character varying(160),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_54 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "AccesosDeEstacionamientos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."AccesosDeEstacionamientos" IS 'Regla adoptada: cardinalidad 1:N propuesta.';


--
-- Name: AccesosDeEstacionamientos_IdAccesoEstacionamiento_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."AccesosDeEstacionamientos" ALTER COLUMN "IdAccesoEstacionamiento" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."AccesosDeEstacionamientos_IdAccesoEstacionamiento_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Aduanas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Aduanas" (
    "IdAduana" integer NOT NULL,
    "IdTerminal" integer NOT NULL,
    "Nombre" character varying(100) NOT NULL,
    "Ubicacion" character varying(160),
    "DeclaracionAduanera" character varying(500),
    "HorarioAtencion" character varying(100),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_49 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: Aduanas_IdAduana_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Aduanas" ALTER COLUMN "IdAduana" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Aduanas_IdAduana_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Aerolineas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Aerolineas" (
    "IdAerolinea" integer NOT NULL,
    "Nombre" character varying(140) NOT NULL,
    "CodigoIATA" character(2) NOT NULL,
    "CodigoICAO" character(3) NOT NULL,
    "Telefono" character varying(25),
    "Correo" character varying(150),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_27 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: Aerolineas_IdAerolinea_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Aerolineas" ALTER COLUMN "IdAerolinea" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Aerolineas_IdAerolinea_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Aeropuertos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Aeropuertos" (
    "IdAeropuerto" integer NOT NULL,
    "IdCiudad" integer NOT NULL,
    "Nombre" character varying(160) NOT NULL,
    "CodigoIATA" character(3) NOT NULL,
    "CodigoICAO" character(4) NOT NULL,
    "Direccion" character varying(250),
    "Telefono" character varying(25),
    "ZonaHoraria" character varying(80) NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_8 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: Aeropuertos_IdAeropuerto_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Aeropuertos" ALTER COLUMN "IdAeropuerto" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Aeropuertos_IdAeropuerto_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: AgenciasDeViajes; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."AgenciasDeViajes" (
    "IdAgenciaViaje" integer NOT NULL,
    "Nombre" character varying(160) NOT NULL,
    "RFC" character varying(20),
    "Telefono" character varying(25),
    "Correo" character varying(150),
    "Direccion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_63 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: AgenciasDeViajes_IdAgenciaViaje_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."AgenciasDeViajes" ALTER COLUMN "IdAgenciaViaje" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."AgenciasDeViajes_IdAgenciaViaje_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: AgentesDeViajes; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."AgentesDeViajes" (
    "IdAgenteViaje" integer NOT NULL,
    "IdSucursal" integer NOT NULL,
    "NombreCompleto" character varying(180) NOT NULL,
    "Correo" character varying(150),
    "Telefono" character varying(25),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_65 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: AgentesDeViajes_IdAgenteViaje_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."AgentesDeViajes" ALTER COLUMN "IdAgenteViaje" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."AgentesDeViajes_IdAgenteViaje_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Aseguradoras; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Aseguradoras" (
    "IdAseguradora" integer NOT NULL,
    "IdTipoAseguradora" integer NOT NULL,
    "Nombre" character varying(160) NOT NULL,
    "Telefono" character varying(25),
    "Correo" character varying(150),
    "Direccion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_44 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: Aseguradoras_IdAseguradora_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Aseguradoras" ALTER COLUMN "IdAseguradora" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Aseguradoras_IdAseguradora_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Asientos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Asientos" (
    "IdAsiento" integer NOT NULL,
    "IdAvion" integer NOT NULL,
    "IdTipoAsiento" integer NOT NULL,
    "IdClaseVuelo" integer NOT NULL,
    "Numero" character varying(10) NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_30 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Asientos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Asientos" IS 'Numero identifica un asiento dentro de su avion. No se almacenan componentes derivados Fila/Letra. La clase es fija para el asiento, segun la regla confirmada. No se afirma que un mismo modelo de avion tenga siempre la misma capacidad.';


--
-- Name: Asientos_IdAsiento_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Asientos" ALTER COLUMN "IdAsiento" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Asientos_IdAsiento_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: AsignacionesDePuertas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."AsignacionesDePuertas" (
    "IdAsignacionPuerta" integer NOT NULL,
    "IdVuelo" integer NOT NULL,
    "IdPuerta" integer NOT NULL,
    "FechaHoraInicio" timestamp(6) without time zone NOT NULL,
    "FechaHoraFin" timestamp(6) without time zone,
    "MotivoCambio" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "AsignacionesDePuertas_check" CHECK ((("FechaHoraFin" IS NULL) OR ("FechaHoraFin" > "FechaHoraInicio"))),
    CONSTRAINT ck_auditoria_34 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "AsignacionesDePuertas"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."AsignacionesDePuertas" IS 'Historial confirmado. Al cambiar la puerta, cerrar la asignacion anterior e insertar otra. Evitar asignaciones simultaneas incompatibles mediante aplicacion o trigger.';


--
-- Name: AsignacionesDePuertas_IdAsignacionPuerta_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."AsignacionesDePuertas" ALTER COLUMN "IdAsignacionPuerta" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."AsignacionesDePuertas_IdAsignacionPuerta_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: AutorizacionesDeTransportes; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."AutorizacionesDeTransportes" (
    "IdAutorizacionTransporte" integer NOT NULL,
    "IdTransporte" integer NOT NULL,
    "IdAeropuerto" integer NOT NULL,
    "NumeroAutorizacion" character varying(50) NOT NULL,
    "FechaInicio" date NOT NULL,
    "FechaFin" date NOT NULL,
    "Observaciones" character varying(300),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_62 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "AutorizacionesDeTransportes"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."AutorizacionesDeTransportes" IS 'Regla adoptada: conexion con Aeropuertos.';


--
-- Name: AutorizacionesDeTransportes_IdAutorizacionTransporte_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."AutorizacionesDeTransportes" ALTER COLUMN "IdAutorizacionTransporte" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."AutorizacionesDeTransportes_IdAutorizacionTransporte_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Aviones; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Aviones" (
    "IdAvion" integer NOT NULL,
    "Matricula" character varying(20) NOT NULL,
    "Modelo" character varying(100) NOT NULL,
    "CapacidadPasajeros" integer NOT NULL,
    "AnioFabricacion" smallint,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "Aviones_CapacidadPasajeros_check" CHECK (("CapacidadPasajeros" > 0)),
    CONSTRAINT ck_auditoria_29 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: Aviones_IdAvion_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Aviones" ALTER COLUMN "IdAvion" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Aviones_IdAvion_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: BitacorasDeCambios; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."BitacorasDeCambios" (
    "IdCambio" integer NOT NULL,
    "UsuarioAccion" integer NOT NULL,
    "TablaAfectada" character varying(128) NOT NULL,
    "IdRegistroAfectado" integer NOT NULL,
    "Accion" character varying(10) NOT NULL,
    "FechaHoraAccion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "Motivo" character varying(300),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "BitacorasDeCambios_Accion_check" CHECK ((("Accion")::text = ANY ((ARRAY['CREA'::character varying, 'MODIFICA'::character varying, 'ELIMINA'::character varying])::text[]))),
    CONSTRAINT ck_auditoria_4 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "BitacorasDeCambios"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."BitacorasDeCambios" IS 'Cabecera inmutable del evento. TablaAfectada e IdRegistroAfectado son una referencia generica, no una FK universal. No auditar recursivamente esta bitacora.';


--
-- Name: BitacorasDeCambios_IdCambio_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."BitacorasDeCambios" ALTER COLUMN "IdCambio" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."BitacorasDeCambios_IdCambio_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Boletos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Boletos" (
    "IdBoleto" integer NOT NULL,
    "IdPasajero" integer NOT NULL,
    "IdVentaBoleto" integer NOT NULL,
    "IdTarifaVuelo" integer NOT NULL,
    "IdAsiento" integer,
    "CodigoBoleto" character varying(40) NOT NULL,
    "FechaEmision" timestamp(6) without time zone NOT NULL,
    "PrecioPactado" numeric(19,4) NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "IdTipoEquipajeReserva" integer,
    "PesoEquipajeReservaKg" numeric(8,2),
    "ImporteEquipajeReserva" numeric(19,4),
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "Boletos_PrecioPactado_check" CHECK (("PrecioPactado" >= (0)::numeric)),
    CONSTRAINT "CK_Boletos_EquipajeReserva" CHECK (((("IdTipoEquipajeReserva" IS NULL) AND ("PesoEquipajeReservaKg" IS NULL) AND ("ImporteEquipajeReserva" IS NULL)) OR (("IdTipoEquipajeReserva" IS NOT NULL) AND ("PesoEquipajeReservaKg" IS NOT NULL) AND ("ImporteEquipajeReserva" IS NOT NULL) AND ("PesoEquipajeReservaKg" > (0)::numeric) AND ("ImporteEquipajeReserva" >= (0)::numeric)))),
    CONSTRAINT ck_auditoria_40 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Boletos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Boletos" IS 'El vuelo se obtiene de TarifasDeVuelos y debe coincidir con el de VentasDeBoletos. PrecioPactado es el precio neto efectivamente acordado, no una copia obligatoria del precio de referencia actual. Asiento opcional; compatibilidad y no duplicacion se controlan en el complemento SQL.';


--
-- Name: Boletos_IdBoleto_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Boletos" ALTER COLUMN "IdBoleto" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Boletos_IdBoleto_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: CheckIns; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."CheckIns" (
    "IdCheckIn" integer NOT NULL,
    "IdBoleto" integer NOT NULL,
    "IdTipoCheckIn" integer NOT NULL,
    "FechaHoraCheckIn" timestamp(6) without time zone NOT NULL,
    "CodigoEmbarque" character varying(50) NOT NULL,
    "Observaciones" character varying(250),
    "IdIdentificacionPasajero" integer,
    "IdentidadVerificada" boolean DEFAULT false NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_41 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "CheckIns"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."CheckIns" IS 'Registro de check-in: identifica el boleto y la identificacion presentada; agrupa equipaje personal en Equipajes. La identificacion debe pertenecer al pasajero del boleto. Documentaciones especiales se vinculan por separado al boleto.';


--
-- Name: CheckIns_IdCheckIn_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."CheckIns" ALTER COLUMN "IdCheckIn" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."CheckIns_IdCheckIn_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Ciudades; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Ciudades" (
    "IdCiudad" integer NOT NULL,
    "IdEstado" integer NOT NULL,
    "Nombre" character varying(120) NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_7 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: Ciudades_IdCiudad_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Ciudades" ALTER COLUMN "IdCiudad" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Ciudades_IdCiudad_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: ClasesDeVuelos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."ClasesDeVuelos" (
    "IdClaseVuelo" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_15 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "ClasesDeVuelos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."ClasesDeVuelos" IS 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.';


--
-- Name: ClasesDeVuelos_IdClaseVuelo_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."ClasesDeVuelos" ALTER COLUMN "IdClaseVuelo" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."ClasesDeVuelos_IdClaseVuelo_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Clientes; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Clientes" (
    "IdCliente" integer NOT NULL,
    "IdTipoCliente" integer NOT NULL,
    "IdDatosFiscales" integer,
    "NombreCompleto" character varying(180) NOT NULL,
    "Correo" character varying(150),
    "Telefono" character varying(25),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_84 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Clientes"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Clientes" IS 'Puede comprar o usar internet sin ser pasajero. No tiene FK a Pasajeros.';


--
-- Name: Clientes_IdCliente_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Clientes" ALTER COLUMN "IdCliente" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Clientes_IdCliente_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: CodigosPostales; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."CodigosPostales" (
    "IdCodigoPostal" integer NOT NULL,
    "IdCiudad" integer NOT NULL,
    "Codigo" character varying(15) NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_110 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "CodigosPostales"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."CodigosPostales" IS 'Una ciudad admite varios codigos postales. No se supone que un codigo determine globalmente una ciudad o un pais.';


--
-- Name: CodigosPostales_IdCodigoPostal_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."CodigosPostales" ALTER COLUMN "IdCodigoPostal" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."CodigosPostales_IdCodigoPostal_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: ComisionesDeAgencias; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."ComisionesDeAgencias" (
    "IdComisionAgencia" integer NOT NULL,
    "IdConvenioAgenciaAerolinea" integer NOT NULL,
    "IdVentaBoleto" integer NOT NULL,
    "FechaHoraComision" timestamp(6) without time zone NOT NULL,
    "PorcentajeAplicado" numeric(5,2) NOT NULL,
    "BaseComision" numeric(19,4) NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "ComisionesDeAgencias_BaseComision_check" CHECK (("BaseComision" >= (0)::numeric)),
    CONSTRAINT "ComisionesDeAgencias_PorcentajeAplicado_check" CHECK ((("PorcentajeAplicado" >= (0)::numeric) AND ("PorcentajeAplicado" <= (100)::numeric))),
    CONSTRAINT ck_auditoria_70 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "ComisionesDeAgencias"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."ComisionesDeAgencias" IS 'BaseComision es el importe elegible para comision y no necesariamente el total facturado. PorcentajeAplicado es una condicion historica que puede negociarse por comision.';


--
-- Name: ComisionesDeAgencias_IdComisionAgencia_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."ComisionesDeAgencias" ALTER COLUMN "IdComisionAgencia" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."ComisionesDeAgencias_IdComisionAgencia_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: ComprasDeProductos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."ComprasDeProductos" (
    "IdCompraProducto" integer NOT NULL,
    "IdProveedor" integer NOT NULL,
    "Folio" character varying(40) NOT NULL,
    "FechaHoraCompra" timestamp(6) without time zone NOT NULL,
    "IdMoneda" integer NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_87 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: ComprasDeProductos_IdCompraProducto_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."ComprasDeProductos" ALTER COLUMN "IdCompraProducto" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."ComprasDeProductos_IdCompraProducto_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Conductores; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Conductores" (
    "IdConductor" integer NOT NULL,
    "IdTransporte" integer NOT NULL,
    "NombreCompleto" character varying(180) NOT NULL,
    "NumeroLicencia" character varying(50) NOT NULL,
    "VencimientoLicencia" date NOT NULL,
    "Telefono" character varying(25),
    "IdPaisEmisor" integer NOT NULL,
    "AutoridadEmisora" character varying(100) NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_57 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Conductores"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Conductores" IS 'Regla adoptada: se conserva la propuesta de un transporte con varios conductores; no conserva historial de reasignaciones.';


--
-- Name: Conductores_IdConductor_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Conductores" ALTER COLUMN "IdConductor" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Conductores_IdConductor_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: ContratosDeTelecomunicaciones; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."ContratosDeTelecomunicaciones" (
    "IdContratoTelecomunicaciones" integer CONSTRAINT "ContratosDeTelecomunicacion_IdContratoTelecomunicacion_not_null" NOT NULL,
    "IdAeropuerto" integer NOT NULL,
    "IdProveedor" integer NOT NULL,
    "NumeroContrato" character varying(60) NOT NULL,
    "FechaInicio" date NOT NULL,
    "FechaFin" date,
    "ImporteMensual" numeric(19,4) NOT NULL,
    "Condiciones" character varying(500),
    "IdMoneda" integer NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "ContratosDeTelecomunicaciones_ImporteMensual_check" CHECK (("ImporteMensual" >= (0)::numeric)),
    CONSTRAINT ck_auditoria_97 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: ContratosDeTelecomunicaciones_IdContratoTelecomunicaciones_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."ContratosDeTelecomunicaciones" ALTER COLUMN "IdContratoTelecomunicaciones" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."ContratosDeTelecomunicaciones_IdContratoTelecomunicaciones_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: ConveniosDeAgenciasConAerolineas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."ConveniosDeAgenciasConAerolineas" (
    "IdConvenioAgenciaAerolinea" integer CONSTRAINT "ConveniosDeAgenciasConAerol_IdConvenioAgenciaAerolinea_not_null" NOT NULL,
    "IdAgenciaViaje" integer NOT NULL,
    "IdAerolinea" integer NOT NULL,
    "FechaInicio" date NOT NULL,
    "FechaFin" date,
    "PorcentajeComision" numeric(5,2) NOT NULL,
    "Condiciones" character varying(500),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "ConveniosDeAgenciasConAerolineas_PorcentajeComision_check" CHECK ((("PorcentajeComision" >= (0)::numeric) AND ("PorcentajeComision" <= (100)::numeric))),
    CONSTRAINT ck_auditoria_69 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "ConveniosDeAgenciasConAerolineas"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."ConveniosDeAgenciasConAerolineas" IS 'Regla adoptada: confirmar los dos extremos propuestos del convenio.';


--
-- Name: ConveniosDeAgenciasConAerolineas_IdConvenioAgenciaAerolinea_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."ConveniosDeAgenciasConAerolineas" ALTER COLUMN "IdConvenioAgenciaAerolinea" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."ConveniosDeAgenciasConAerolineas_IdConvenioAgenciaAerolinea_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: ConveniosDeEstacionamientos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."ConveniosDeEstacionamientos" (
    "IdConvenioEstacionamiento" integer NOT NULL,
    "IdEstacionamiento" integer NOT NULL,
    "Nombre" character varying(120) NOT NULL,
    "Contraparte" character varying(180) NOT NULL,
    "FechaInicio" date NOT NULL,
    "FechaFin" date,
    "PorcentajeDescuento" numeric(5,2) DEFAULT 0 NOT NULL,
    "Condiciones" character varying(500),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "ConveniosDeEstacionamientos_PorcentajeDescuento_check" CHECK ((("PorcentajeDescuento" >= (0)::numeric) AND ("PorcentajeDescuento" <= (100)::numeric))),
    CONSTRAINT ck_auditoria_55 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "ConveniosDeEstacionamientos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."ConveniosDeEstacionamientos" IS 'Regla adoptada: cardinalidad propuesta desde Estacionamientos.';


--
-- Name: ConveniosDeEstacionamientos_IdConvenioEstacionamiento_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."ConveniosDeEstacionamientos" ALTER COLUMN "IdConvenioEstacionamiento" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."ConveniosDeEstacionamientos_IdConvenioEstacionamiento_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: ConveniosDeTransportes; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."ConveniosDeTransportes" (
    "IdConvenioTransporte" integer NOT NULL,
    "IdTransporte" integer NOT NULL,
    "IdAgenciaViaje" integer NOT NULL,
    "FechaInicio" date NOT NULL,
    "FechaFin" date,
    "Condiciones" character varying(500),
    "DescuentoPorcentaje" numeric(5,2) DEFAULT 0 NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "ConveniosDeTransportes_DescuentoPorcentaje_check" CHECK ((("DescuentoPorcentaje" >= (0)::numeric) AND ("DescuentoPorcentaje" <= (100)::numeric))),
    CONSTRAINT ck_auditoria_71 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: ConveniosDeTransportes_IdConvenioTransporte_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."ConveniosDeTransportes" ALTER COLUMN "IdConvenioTransporte" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."ConveniosDeTransportes_IdConvenioTransporte_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: CredencialesDeEmpleados; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."CredencialesDeEmpleados" (
    "IdCredencialEmpleado" integer NOT NULL,
    "IdEmpleado" integer NOT NULL,
    "NumeroCredencial" character varying(50) NOT NULL,
    "FechaEmision" date NOT NULL,
    "FechaVencimiento" date NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_80 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "CredencialesDeEmpleados"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."CredencialesDeEmpleados" IS 'La FK unica conserva Empleados-CredencialesDeEmpleados 1:1.';


--
-- Name: CredencialesDeEmpleados_IdCredencialEmpleado_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."CredencialesDeEmpleados" ALTER COLUMN "IdCredencialEmpleado" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."CredencialesDeEmpleados_IdCredencialEmpleado_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: DatosFiscales; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."DatosFiscales" (
    "IdDatosFiscales" integer NOT NULL,
    "RFC" character varying(20) NOT NULL,
    "RazonSocial" character varying(200) NOT NULL,
    "DireccionFiscal" character varying(300),
    "CodigoPostal" character varying(15),
    "CorreoFacturacion" character varying(150),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_35 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: DatosFiscales_IdDatosFiscales_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."DatosFiscales" ALTER COLUMN "IdDatosFiscales" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."DatosFiscales_IdDatosFiscales_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: DefinicionesDePermisos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."DefinicionesDePermisos" (
    "IdDefinicionPermiso" integer NOT NULL,
    "Codigo" character varying(80) NOT NULL,
    "Nombre" character varying(100) NOT NULL,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_105 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "DefinicionesDePermisos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."DefinicionesDePermisos" IS 'Un codigo tiene un significado global: regla adoptada pendiente de confirmacion expresa.';


--
-- Name: DefinicionesDePermisos_IdDefinicionPermiso_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."DefinicionesDePermisos" ALTER COLUMN "IdDefinicionPermiso" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."DefinicionesDePermisos_IdDefinicionPermiso_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Departamentos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Departamentos" (
    "IdDepartamento" integer NOT NULL,
    "Nombre" character varying(100) NOT NULL,
    "Descripcion" character varying(300),
    "Ubicacion" character varying(160),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_76 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: DepartamentosPuestos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."DepartamentosPuestos" (
    "IdDepartamentoPuesto" integer NOT NULL,
    "IdDepartamento" integer NOT NULL,
    "IdPuesto" integer NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_78 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: DepartamentosPuestos_IdDepartamentoPuesto_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."DepartamentosPuestos" ALTER COLUMN "IdDepartamentoPuesto" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."DepartamentosPuestos_IdDepartamentoPuesto_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Departamentos_IdDepartamento_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Departamentos" ALTER COLUMN "IdDepartamento" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Departamentos_IdDepartamento_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: DetallesDeCambios; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."DetallesDeCambios" (
    "IdDetalleCambio" integer NOT NULL,
    "IdCambio" integer NOT NULL,
    "NombreColumna" character varying(128) NOT NULL,
    "ValorAnterior" text,
    "ValorNuevo" text,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_106 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "DetallesDeCambios"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."DetallesDeCambios" IS 'Un valor escalar anterior y nuevo por atributo; no guardar listas ni objetos anidados como sustituto de relaciones.';


--
-- Name: DetallesDeCambios_IdDetalleCambio_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."DetallesDeCambios" ALTER COLUMN "IdDetalleCambio" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."DetallesDeCambios_IdDetalleCambio_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: DetallesDeComprasDeProductos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."DetallesDeComprasDeProductos" (
    "IdDetalleCompraProducto" integer NOT NULL,
    "IdCompraProducto" integer NOT NULL,
    "IdProducto" integer NOT NULL,
    "Cantidad" numeric(12,3) NOT NULL,
    "CostoUnitario" numeric(19,4) NOT NULL,
    "Descuento" numeric(19,4) DEFAULT 0 NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "DetallesDeComprasDeProductos_Cantidad_check" CHECK (("Cantidad" > (0)::numeric)),
    CONSTRAINT "DetallesDeComprasDeProductos_CostoUnitario_check" CHECK (("CostoUnitario" >= (0)::numeric)),
    CONSTRAINT "DetallesDeComprasDeProductos_Descuento_check" CHECK (("Descuento" >= (0)::numeric)),
    CONSTRAINT "DetallesDeComprasDeProductos_check" CHECK (("Descuento" <= ("Cantidad" * "CostoUnitario"))),
    CONSTRAINT ck_auditoria_89 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: DetallesDeComprasDeProductos_IdDetalleCompraProducto_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."DetallesDeComprasDeProductos" ALTER COLUMN "IdDetalleCompraProducto" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."DetallesDeComprasDeProductos_IdDetalleCompraProducto_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: DetallesDeFacturas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."DetallesDeFacturas" (
    "IdDetalleFactura" integer NOT NULL,
    "IdFactura" integer NOT NULL,
    "NumeroLinea" integer NOT NULL,
    "Descripcion" character varying(300) NOT NULL,
    "Cantidad" numeric(12,3) NOT NULL,
    "PrecioUnitario" numeric(19,4) NOT NULL,
    "Descuento" numeric(19,4) DEFAULT 0 NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "DetallesDeFacturas_Cantidad_check" CHECK (("Cantidad" > (0)::numeric)),
    CONSTRAINT "DetallesDeFacturas_Descuento_check" CHECK (("Descuento" >= (0)::numeric)),
    CONSTRAINT "DetallesDeFacturas_PrecioUnitario_check" CHECK (("PrecioUnitario" >= (0)::numeric)),
    CONSTRAINT "DetallesDeFacturas_check" CHECK (("Descuento" <= ("Cantidad" * "PrecioUnitario"))),
    CONSTRAINT ck_auditoria_92 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: DetallesDeFacturas_IdDetalleFactura_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."DetallesDeFacturas" ALTER COLUMN "IdDetalleFactura" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."DetallesDeFacturas_IdDetalleFactura_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: DetallesDeNotasDeCreditos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."DetallesDeNotasDeCreditos" (
    "IdDetalleNotaCredito" integer NOT NULL,
    "IdNotaCredito" integer NOT NULL,
    "IdDetalleFactura" integer NOT NULL,
    "Cantidad" numeric(12,3) NOT NULL,
    "Descripcion" character varying(300),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "DetallesDeNotasDeCreditos_Cantidad_check" CHECK (("Cantidad" > (0)::numeric)),
    CONSTRAINT ck_auditoria_94 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "DetallesDeNotasDeCreditos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."DetallesDeNotasDeCreditos" IS 'Se acredita una cantidad al precio neto proporcional del detalle original. Descripcion es una observacion libre del abono, no una copia obligatoria de la descripcion facturada. Los abonos no pueden exceder la cantidad original.';


--
-- Name: DetallesDeNotasDeCreditos_IdDetalleNotaCredito_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."DetallesDeNotasDeCreditos" ALTER COLUMN "IdDetalleNotaCredito" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."DetallesDeNotasDeCreditos_IdDetalleNotaCredito_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: DetallesDePedidos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."DetallesDePedidos" (
    "IdDetallePedido" integer NOT NULL,
    "IdTienda" integer NOT NULL,
    "IdCompraProducto" integer NOT NULL,
    "FechaHoraAsignacion" timestamp(6) without time zone NOT NULL,
    "ImporteAsignado" numeric(19,4),
    "Observaciones" character varying(300),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "DetallesDePedidos_ImporteAsignado_check" CHECK ((("ImporteAsignado" IS NULL) OR ("ImporteAsignado" >= (0)::numeric))),
    CONSTRAINT ck_auditoria_88 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "DetallesDePedidos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."DetallesDePedidos" IS 'Distribuye una compra entre tiendas. El reparto de unidades por producto necesita una decision posterior; esta tabla registra el destino global de cada compra.';


--
-- Name: DetallesDePedidos_IdDetallePedido_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."DetallesDePedidos" ALTER COLUMN "IdDetallePedido" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."DetallesDePedidos_IdDetallePedido_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: DetallesDeReservas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."DetallesDeReservas" (
    "IdDetalleReserva" integer NOT NULL,
    "IdReservaAgencia" integer NOT NULL,
    "IdVuelo" integer NOT NULL,
    "Cantidad" integer NOT NULL,
    "PrecioUnitario" numeric(19,4) NOT NULL,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "DetallesDeReservas_Cantidad_check" CHECK (("Cantidad" > 0)),
    CONSTRAINT "DetallesDeReservas_PrecioUnitario_check" CHECK (("PrecioUnitario" >= (0)::numeric)),
    CONSTRAINT ck_auditoria_68 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "DetallesDeReservas"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."DetallesDeReservas" IS 'Regla adoptada: el extremo de la linea entre DetallesDeReservas y Vuelos.';


--
-- Name: DetallesDeReservas_IdDetalleReserva_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."DetallesDeReservas" ALTER COLUMN "IdDetalleReserva" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."DetallesDeReservas_IdDetalleReserva_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: DetallesDeVentasDeProductos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."DetallesDeVentasDeProductos" (
    "IdDetalleVentaProducto" integer NOT NULL,
    "IdVentaProducto" integer NOT NULL,
    "IdProducto" integer NOT NULL,
    "Cantidad" numeric(12,3) NOT NULL,
    "PrecioUnitario" numeric(19,4) NOT NULL,
    "Descuento" numeric(19,4) DEFAULT 0 NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "DetallesDeVentasDeProductos_Cantidad_check" CHECK (("Cantidad" > (0)::numeric)),
    CONSTRAINT "DetallesDeVentasDeProductos_Descuento_check" CHECK (("Descuento" >= (0)::numeric)),
    CONSTRAINT "DetallesDeVentasDeProductos_PrecioUnitario_check" CHECK (("PrecioUnitario" >= (0)::numeric)),
    CONSTRAINT "DetallesDeVentasDeProductos_check" CHECK (("Descuento" <= ("Cantidad" * "PrecioUnitario"))),
    CONSTRAINT ck_auditoria_91 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: DetallesDeVentasDeProductos_IdDetalleVentaProducto_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."DetallesDeVentasDeProductos" ALTER COLUMN "IdDetalleVentaProducto" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."DetallesDeVentasDeProductos_IdDetalleVentaProducto_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: DiasDeSemanas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."DiasDeSemanas" (
    "IdDiaSemana" integer NOT NULL,
    "Numero" smallint NOT NULL,
    "Nombre" character varying(12) NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "DiasDeSemanas_Numero_check" CHECK ((("Numero" >= 1) AND ("Numero" <= 7))),
    CONSTRAINT "DiasDeSemanas_Numero_check1" CHECK ((("Numero" >= 0) AND ("Numero" <= 255))),
    CONSTRAINT ck_auditoria_108 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "DiasDeSemanas"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."DiasDeSemanas" IS 'Numero ISO: lunes=1 a domingo=7. Cada fila representa un dia; no guardar una lista en Horarios.';


--
-- Name: DiasDeSemanas_IdDiaSemana_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."DiasDeSemanas" ALTER COLUMN "IdDiaSemana" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."DiasDeSemanas_IdDiaSemana_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Documentaciones; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Documentaciones" (
    "IdDocumentacion" integer NOT NULL,
    "IdBoleto" integer NOT NULL,
    "IdTipoDocumentacion" integer NOT NULL,
    "CodigoDocumentacion" character varying(50) NOT NULL,
    "Descripcion" character varying(300) NOT NULL,
    "Cantidad" smallint DEFAULT 1 NOT NULL,
    "PesoTotalKg" numeric(9,2),
    "LargoCm" numeric(7,2),
    "AnchoCm" numeric(7,2),
    "AltoCm" numeric(7,2),
    "RequiereAutorizacion" boolean DEFAULT false NOT NULL,
    "EstadoRevision" character varying(12) DEFAULT 'PENDIENTE'::character varying NOT NULL,
    "Observaciones" character varying(400),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "Documentaciones_AltoCm_check" CHECK ((("AltoCm" IS NULL) OR ("AltoCm" > (0)::numeric))),
    CONSTRAINT "Documentaciones_AnchoCm_check" CHECK ((("AnchoCm" IS NULL) OR ("AnchoCm" > (0)::numeric))),
    CONSTRAINT "Documentaciones_Cantidad_check" CHECK (("Cantidad" > 0)),
    CONSTRAINT "Documentaciones_EstadoRevision_check" CHECK ((("EstadoRevision")::text = ANY ((ARRAY['PENDIENTE'::character varying, 'AUTORIZADA'::character varying, 'RECHAZADA'::character varying])::text[]))),
    CONSTRAINT "Documentaciones_LargoCm_check" CHECK ((("LargoCm" IS NULL) OR ("LargoCm" > (0)::numeric))),
    CONSTRAINT "Documentaciones_PesoTotalKg_check" CHECK ((("PesoTotalKg" IS NULL) OR ("PesoTotalKg" >= (0)::numeric))),
    CONSTRAINT ck_auditoria_39 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Documentaciones"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Documentaciones" IS 'Mascotas, instrumentos y paquetes especiales externos al equipaje personal. Se vinculan al boleto, incluso antes del check-in. No son documentos de identidad. PesoTotalKg corresponde a todas las unidades de la fila.';


--
-- Name: Documentaciones_IdDocumentacion_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Documentaciones" ALTER COLUMN "IdDocumentacion" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Documentaciones_IdDocumentacion_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Empleados; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Empleados" (
    "IdEmpleado" integer NOT NULL,
    "IdAeropuerto" integer NOT NULL,
    "IdHorario" integer NOT NULL,
    "NumeroEmpleado" character varying(30) NOT NULL,
    "Nombres" character varying(100) NOT NULL,
    "Apellidos" character varying(120) NOT NULL,
    "FechaContratacion" date NOT NULL,
    "Correo" character varying(150),
    "Telefono" character varying(25),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_75 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: EmpleadosPuestos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."EmpleadosPuestos" (
    "IdEmpleadoPuesto" integer NOT NULL,
    "IdEmpleado" integer NOT NULL,
    "IdPuesto" integer NOT NULL,
    "FechaInicio" date NOT NULL,
    "FechaFin" date,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_79 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: EmpleadosPuestos_IdEmpleadoPuesto_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."EmpleadosPuestos" ALTER COLUMN "IdEmpleadoPuesto" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."EmpleadosPuestos_IdEmpleadoPuesto_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Empleados_IdEmpleado_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Empleados" ALTER COLUMN "IdEmpleado" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Empleados_IdEmpleado_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Equipajes; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Equipajes" (
    "IdEquipaje" integer NOT NULL,
    "IdCheckIn" integer NOT NULL,
    "IdTipoEquipaje" integer NOT NULL,
    "Etiqueta" character varying(40) NOT NULL,
    "PesoKg" numeric(7,2) NOT NULL,
    "ModalidadTransporte" character varying(10) NOT NULL,
    "LargoCm" numeric(7,2),
    "AnchoCm" numeric(7,2),
    "AltoCm" numeric(7,2),
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "Equipajes_AltoCm_check" CHECK ((("AltoCm" IS NULL) OR ("AltoCm" > (0)::numeric))),
    CONSTRAINT "Equipajes_AnchoCm_check" CHECK ((("AnchoCm" IS NULL) OR ("AnchoCm" > (0)::numeric))),
    CONSTRAINT "Equipajes_LargoCm_check" CHECK ((("LargoCm" IS NULL) OR ("LargoCm" > (0)::numeric))),
    CONSTRAINT "Equipajes_ModalidadTransporte_check" CHECK ((("ModalidadTransporte")::text = ANY ((ARRAY['CABINA'::character varying, 'BODEGA'::character varying])::text[]))),
    CONSTRAINT "Equipajes_PesoKg_check" CHECK (("PesoKg" >= (0)::numeric)),
    CONSTRAINT ck_auditoria_38 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Equipajes"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Equipajes" IS 'Una fila por maleta, mochila o pieza de equipaje personal presentada en un check-in. Pasajero y vuelo se obtienen del check-in y su boleto; no duplicar IdPasajero.';


--
-- Name: Equipajes_IdEquipaje_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Equipajes" ALTER COLUMN "IdEquipaje" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Equipajes_IdEquipaje_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Escalas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Escalas" (
    "IdEscala" integer NOT NULL,
    "IdVuelo" integer NOT NULL,
    "Orden" smallint NOT NULL,
    "Lugar" character varying(160) NOT NULL,
    "LlegadaProgramada" timestamp(6) without time zone,
    "SalidaProgramada" timestamp(6) without time zone,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_32 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Escalas"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Escalas" IS 'Lugar conserva el nombre de la escala; una FK adicional a Aeropuertos queda como mejora pendiente de confirmar.';


--
-- Name: Escalas_IdEscala_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Escalas" ALTER COLUMN "IdEscala" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Escalas_IdEscala_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Estacionamientos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Estacionamientos" (
    "IdEstacionamiento" integer NOT NULL,
    "IdAeropuerto" integer NOT NULL,
    "IdTipoEstacionamiento" integer NOT NULL,
    "Nombre" character varying(100) NOT NULL,
    "Ubicacion" character varying(200),
    "CapacidadVehiculos" integer NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "Estacionamientos_CapacidadVehiculos_check" CHECK (("CapacidadVehiculos" > 0)),
    CONSTRAINT ck_auditoria_50 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: Estacionamientos_IdEstacionamiento_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Estacionamientos" ALTER COLUMN "IdEstacionamiento" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Estacionamientos_IdEstacionamiento_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Estados; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Estados" (
    "IdEstado" integer NOT NULL,
    "IdPais" integer NOT NULL,
    "Nombre" character varying(100) NOT NULL,
    "Codigo" character varying(10),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_6 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: Estados_IdEstado_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Estados" ALTER COLUMN "IdEstado" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Estados_IdEstado_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Facturas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Facturas" (
    "IdFactura" integer NOT NULL,
    "IdDatosFiscales" integer NOT NULL,
    "Folio" character varying(40) NOT NULL,
    "FechaHoraEmision" timestamp(6) without time zone NOT NULL,
    "IdMoneda" integer NOT NULL,
    "IdVenta" integer NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_47 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Facturas"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Facturas" IS 'Cada factura pertenece a una venta; una venta confirmada debe tener exactamente una factura. El receptor fiscal es una eleccion de facturacion, no necesariamente los datos actuales del comprador. Consultar vTotalesDeFacturas.';


--
-- Name: Facturas_IdFactura_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Facturas" ALTER COLUMN "IdFactura" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Facturas_IdFactura_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: FiltrosDeSeguridad; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."FiltrosDeSeguridad" (
    "IdFiltroSeguridad" integer NOT NULL,
    "IdPasajero" integer NOT NULL,
    "FechaHoraRevision" timestamp(6) without time zone NOT NULL,
    "Resultado" character varying(40) NOT NULL,
    "Observaciones" character varying(400),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_42 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "FiltrosDeSeguridad"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."FiltrosDeSeguridad" IS 'Regla adoptada: se propone como evento de revision por pasajero, no como instalacion fisica.';


--
-- Name: FiltrosDeSeguridad_IdFiltroSeguridad_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."FiltrosDeSeguridad" ALTER COLUMN "IdFiltroSeguridad" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."FiltrosDeSeguridad_IdFiltroSeguridad_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Horarios; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Horarios" (
    "IdHorario" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "HoraInicio" time without time zone NOT NULL,
    "HoraFin" time without time zone NOT NULL,
    "Descripcion" character varying(160),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "Horarios_check" CHECK (("HoraInicio" <> "HoraFin")),
    CONSTRAINT ck_auditoria_74 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: HorariosDias; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."HorariosDias" (
    "IdHorarioDia" integer NOT NULL,
    "IdHorario" integer NOT NULL,
    "IdDiaSemana" integer NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_109 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "HorariosDias"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."HorariosDias" IS 'Tabla asociativa que representa los dias aplicables a cada horario.';


--
-- Name: HorariosDias_IdHorarioDia_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."HorariosDias" ALTER COLUMN "IdHorarioDia" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."HorariosDias_IdHorarioDia_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Horarios_IdHorario_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Horarios" ALTER COLUMN "IdHorario" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Horarios_IdHorario_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: IdentificacionesDePasajeros; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."IdentificacionesDePasajeros" (
    "IdIdentificacionPasajero" integer NOT NULL,
    "IdPasajero" integer NOT NULL,
    "IdTipoIdentificacion" integer NOT NULL,
    "IdPaisEmisor" integer NOT NULL,
    "AutoridadEmisora" character varying(100),
    "NumeroIdentificacion" character varying(60) NOT NULL,
    "FechaExpedicion" date,
    "FechaVencimiento" date,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "IdentificacionesDePasajeros_check" CHECK ((("FechaVencimiento" IS NULL) OR ("FechaExpedicion" IS NULL) OR ("FechaVencimiento" > "FechaExpedicion"))),
    CONSTRAINT ck_auditoria_113 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "IdentificacionesDePasajeros"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."IdentificacionesDePasajeros" IS 'Datos de identificacion personal independientes del equipaje y de mascotas o paquetes. Una identificacion puede presentarse en varios check-ins del mismo pasajero; no repetir sus atributos en cada check-in.';


--
-- Name: IdentificacionesDePasajeros_IdIdentificacionPasajero_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."IdentificacionesDePasajeros" ALTER COLUMN "IdIdentificacionPasajero" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."IdentificacionesDePasajeros_IdIdentificacionPasajero_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Impuestos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Impuestos" (
    "IdImpuesto" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "Tasa" numeric(9,6) NOT NULL,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "Impuestos_Tasa_check" CHECK (("Tasa" >= (0)::numeric)),
    CONSTRAINT ck_auditoria_95 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: ImpuestosDeDetallesDeFacturas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."ImpuestosDeDetallesDeFacturas" (
    "IdImpuestoDetalleFactura" integer NOT NULL,
    "IdDetalleFactura" integer NOT NULL,
    "IdImpuesto" integer NOT NULL,
    "BaseGravable" numeric(19,4) NOT NULL,
    "TasaAplicada" numeric(9,6) NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "ImpuestosDeDetallesDeFacturas_BaseGravable_check" CHECK (("BaseGravable" >= (0)::numeric)),
    CONSTRAINT "ImpuestosDeDetallesDeFacturas_TasaAplicada_check" CHECK (("TasaAplicada" >= (0)::numeric)),
    CONSTRAINT ck_auditoria_96 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "ImpuestosDeDetallesDeFacturas"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."ImpuestosDeDetallesDeFacturas" IS 'BaseGravable se declara independiente por impuesto (pueden existir bases distintas en una linea). TasaAplicada es la tasa historica acordada, no depende de la tasa de referencia actual. Importe no se almacena.';


--
-- Name: ImpuestosDeDetallesDeFacturas_IdImpuestoDetalleFactura_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."ImpuestosDeDetallesDeFacturas" ALTER COLUMN "IdImpuestoDetalleFactura" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."ImpuestosDeDetallesDeFacturas_IdImpuestoDetalleFactura_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Impuestos_IdImpuesto_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Impuestos" ALTER COLUMN "IdImpuesto" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Impuestos_IdImpuesto_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: LineasTelefonicas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."LineasTelefonicas" (
    "IdLineaTelefonica" integer NOT NULL,
    "IdContratoTelecomunicaciones" integer NOT NULL,
    "NumeroLinea" character varying(30) NOT NULL,
    "TipoLinea" character varying(40) NOT NULL,
    "FechaActivacion" date NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_98 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: LineasTelefonicas_IdLineaTelefonica_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."LineasTelefonicas" ALTER COLUMN "IdLineaTelefonica" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."LineasTelefonicas_IdLineaTelefonica_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Llamadas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Llamadas" (
    "IdLlamada" integer NOT NULL,
    "IdTelefono" integer NOT NULL,
    "NumeroDestino" character varying(30) NOT NULL,
    "FechaHoraInicio" timestamp(6) without time zone NOT NULL,
    "FechaHoraFin" timestamp(6) without time zone,
    "TipoLlamada" character varying(30),
    "Costo" numeric(19,4),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "Llamadas_Costo_check" CHECK ((("Costo" IS NULL) OR ("Costo" >= (0)::numeric))),
    CONSTRAINT ck_auditoria_100 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: Llamadas_IdLlamada_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Llamadas" ALTER COLUMN "IdLlamada" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Llamadas_IdLlamada_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Migraciones; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Migraciones" (
    "IdMigracion" integer NOT NULL,
    "IdPasajero" integer NOT NULL,
    "FechaHoraControl" timestamp(6) without time zone NOT NULL,
    "TipoMovimiento" character varying(20) NOT NULL,
    "Resultado" character varying(40) NOT NULL,
    "Observaciones" character varying(400),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_43 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Migraciones"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Migraciones" IS 'Regla adoptada: cardinalidad propuesta Pasajeros 1:N Migraciones.';


--
-- Name: Migraciones_IdMigracion_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Migraciones" ALTER COLUMN "IdMigracion" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Migraciones_IdMigracion_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Monedas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Monedas" (
    "IdMoneda" integer NOT NULL,
    "CodigoISO3" character(3) NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "Decimales" smallint NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "Monedas_Decimales_check" CHECK ((("Decimales" >= 0) AND ("Decimales" <= 4))),
    CONSTRAINT "Monedas_Decimales_check1" CHECK ((("Decimales" >= 0) AND ("Decimales" <= 255))),
    CONSTRAINT ck_auditoria_111 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Monedas"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Monedas" IS 'Monedas admitidas. Codigos y precision se consideran inmutables una vez usados. La carga futura podra incluir MXN, USD, EUR, CAD y otras monedas.';


--
-- Name: Monedas_IdMoneda_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Monedas" ALTER COLUMN "IdMoneda" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Monedas_IdMoneda_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: MotivosDeViajes; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."MotivosDeViajes" (
    "IdMotivoViaje" integer NOT NULL,
    "IdPasajero" integer NOT NULL,
    "Motivo" character varying(100) NOT NULL,
    "Descripcion" character varying(300),
    "FechaRegistro" date NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_37 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "MotivosDeViajes"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."MotivosDeViajes" IS 'Registro historico por pasajero, no un catalogo compartido.';


--
-- Name: MotivosDeViajes_IdMotivoViaje_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."MotivosDeViajes" ALTER COLUMN "IdMotivoViaje" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."MotivosDeViajes_IdMotivoViaje_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: NotasDeCreditos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."NotasDeCreditos" (
    "IdNotaCredito" integer NOT NULL,
    "IdFactura" integer NOT NULL,
    "Folio" character varying(40) NOT NULL,
    "FechaHoraEmision" timestamp(6) without time zone NOT NULL,
    "Motivo" character varying(300) NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_93 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: NotasDeCreditos_IdNotaCredito_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."NotasDeCreditos" ALTER COLUMN "IdNotaCredito" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."NotasDeCreditos_IdNotaCredito_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: OperacionesDeAerolineasEnTerminales; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."OperacionesDeAerolineasEnTerminales" (
    "IdOperacion" integer NOT NULL,
    "IdTerminal" integer NOT NULL,
    "IdAerolinea" integer NOT NULL,
    "FechaInicio" date NOT NULL,
    "FechaFin" date,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_28 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "OperacionesDeAerolineasEnTerminales"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."OperacionesDeAerolineasEnTerminales" IS 'Tabla intermedia entre Terminales y Aerolineas.';


--
-- Name: OperacionesDeAerolineasEnTerminales_IdOperacion_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."OperacionesDeAerolineasEnTerminales" ALTER COLUMN "IdOperacion" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."OperacionesDeAerolineasEnTerminales_IdOperacion_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Pagos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Pagos" (
    "IdPago" integer NOT NULL,
    "IdTipoPago" integer NOT NULL,
    "FechaHoraPago" timestamp(6) without time zone NOT NULL,
    "Monto" numeric(19,4) NOT NULL,
    "IdMoneda" integer NOT NULL,
    "Referencia" character varying(100),
    "EstadoPago" character varying(30) DEFAULT 'REGISTRADO'::character varying NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "EsSimulado" boolean,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "Pagos_Monto_check" CHECK (("Monto" > (0)::numeric)),
    CONSTRAINT ck_auditoria_46 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Pagos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Pagos" IS 'Un pago puede cubrir varias VentasDeBoletos. Validar que los importes asignados no excedan el pago.';


--
-- Name: Pagos_IdPago_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Pagos" ALTER COLUMN "IdPago" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Pagos_IdPago_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Paises; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Paises" (
    "IdPais" integer NOT NULL,
    "Nombre" character varying(100) NOT NULL,
    "CodigoISO2" character(2) NOT NULL,
    "CodigoISO3" character(3) NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_5 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: Paises_IdPais_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Paises" ALTER COLUMN "IdPais" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Paises_IdPais_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: PaquetesDeViajes; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."PaquetesDeViajes" (
    "IdPaqueteViaje" integer NOT NULL,
    "IdAgenciaViaje" integer NOT NULL,
    "Nombre" character varying(140) NOT NULL,
    "Descripcion" character varying(600),
    "Precio" numeric(19,4) NOT NULL,
    "IdMoneda" integer NOT NULL,
    "DuracionDias" integer,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "PaquetesDeViajes_Precio_check" CHECK (("Precio" >= (0)::numeric)),
    CONSTRAINT ck_auditoria_66 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: PaquetesDeViajes_IdPaqueteViaje_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."PaquetesDeViajes" ALTER COLUMN "IdPaqueteViaje" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."PaquetesDeViajes_IdPaqueteViaje_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: ParadasDeTransportes; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."ParadasDeTransportes" (
    "IdParadaTransporte" integer NOT NULL,
    "IdRutaTransporte" integer NOT NULL,
    "IdCiudad" integer NOT NULL,
    "Nombre" character varying(120) NOT NULL,
    "Direccion" character varying(250),
    "Orden" smallint NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_59 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "ParadasDeTransportes"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."ParadasDeTransportes" IS 'Se conserva una ruta por parada; compartir una parada entre rutas requeriria revisar el modelo.';


--
-- Name: ParadasDeTransportes_IdParadaTransporte_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."ParadasDeTransportes" ALTER COLUMN "IdParadaTransporte" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."ParadasDeTransportes_IdParadaTransporte_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Pasajeros; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Pasajeros" (
    "IdPasajero" integer NOT NULL,
    "IdDatosFiscales" integer,
    "Nombres" character varying(100) NOT NULL,
    "Apellidos" character varying(120) NOT NULL,
    "FechaNacimiento" date,
    "Correo" character varying(150),
    "Telefono" character varying(25),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "IdUsuario" integer,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_36 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Pasajeros"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Pasajeros" IS 'Se conserva DatosFiscales 1:N Pasajeros. Clientes y Pasajeros son independientes.';


--
-- Name: Pasajeros_IdPasajero_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Pasajeros" ALTER COLUMN "IdPasajero" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Pasajeros_IdPasajero_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Permisos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Permisos" (
    "IdPermiso" integer NOT NULL,
    "IdRol" integer NOT NULL,
    "IdDefinicionPermiso" integer NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_3 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Permisos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Permisos" IS 'Cada fila es un permiso asignado a un solo rol. Su definicion compartida se referencia sin duplicar su significado.';


--
-- Name: Permisos_IdPermiso_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Permisos" ALTER COLUMN "IdPermiso" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Permisos_IdPermiso_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Pistas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Pistas" (
    "IdPista" integer NOT NULL,
    "IdAeropuerto" integer NOT NULL,
    "Codigo" character varying(15) NOT NULL,
    "LongitudMetros" numeric(9,2) NOT NULL,
    "AnchoMetros" numeric(7,2) NOT NULL,
    "Superficie" character varying(60),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "Pistas_AnchoMetros_check" CHECK (("AnchoMetros" > (0)::numeric)),
    CONSTRAINT "Pistas_LongitudMetros_check" CHECK (("LongitudMetros" > (0)::numeric)),
    CONSTRAINT ck_auditoria_12 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: Pistas_IdPista_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Pistas" ALTER COLUMN "IdPista" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Pistas_IdPista_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: PoliticasDeAccesos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."PoliticasDeAccesos" (
    "IdPoliticaAcceso" integer NOT NULL,
    "IdRedInternet" integer NOT NULL,
    "Nombre" character varying(100) NOT NULL,
    "DuracionMaximaMinutos" integer,
    "VelocidadMaximaMbps" numeric(10,2),
    "RequiereAutenticacion" boolean DEFAULT true NOT NULL,
    "Descripcion" character varying(400),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_103 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "PoliticasDeAccesos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."PoliticasDeAccesos" IS 'Regla adoptada: cardinalidad propuesta RedesDeInternet 1:N PoliticasDeAccesos.';


--
-- Name: PoliticasDeAccesos_IdPoliticaAcceso_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."PoliticasDeAccesos" ALTER COLUMN "IdPoliticaAcceso" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."PoliticasDeAccesos_IdPoliticaAcceso_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: PolizasDeSeguros; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."PolizasDeSeguros" (
    "IdPolizaSeguro" integer NOT NULL,
    "IdBoleto" integer NOT NULL,
    "IdAseguradora" integer NOT NULL,
    "NumeroPoliza" character varying(60) NOT NULL,
    "VigenciaInicio" timestamp(6) without time zone NOT NULL,
    "VigenciaFin" timestamp(6) without time zone NOT NULL,
    "Cobertura" character varying(500),
    "Prima" numeric(19,4) NOT NULL,
    "IdMoneda" integer NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "PolizasDeSeguros_Prima_check" CHECK (("Prima" >= (0)::numeric)),
    CONSTRAINT ck_auditoria_45 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "PolizasDeSeguros"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."PolizasDeSeguros" IS 'Regla adoptada: se propone Boletos 1:N PolizasDeSeguros; conexion confirmada, cardinalidad pendiente.';


--
-- Name: PolizasDeSeguros_IdPolizaSeguro_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."PolizasDeSeguros" ALTER COLUMN "IdPolizaSeguro" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."PolizasDeSeguros_IdPolizaSeguro_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Productos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Productos" (
    "IdProducto" integer NOT NULL,
    "IdTipoProducto" integer NOT NULL,
    "Codigo" character varying(40) NOT NULL,
    "Nombre" character varying(140) NOT NULL,
    "Descripcion" character varying(300),
    "UnidadMedida" character varying(30) NOT NULL,
    "PrecioVenta" numeric(19,4) NOT NULL,
    "IdMoneda" integer NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "Productos_PrecioVenta_check" CHECK (("PrecioVenta" >= (0)::numeric)),
    CONSTRAINT ck_auditoria_85 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: Productos_IdProducto_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Productos" ALTER COLUMN "IdProducto" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Productos_IdProducto_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Proveedores; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Proveedores" (
    "IdProveedor" integer NOT NULL,
    "IdTipoProveedor" integer NOT NULL,
    "RazonSocial" character varying(180) NOT NULL,
    "RFC" character varying(20),
    "Telefono" character varying(25),
    "Correo" character varying(150),
    "Direccion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_86 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: Proveedores_IdProveedor_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Proveedores" ALTER COLUMN "IdProveedor" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Proveedores_IdProveedor_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Puertas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Puertas" (
    "IdPuerta" integer NOT NULL,
    "IdSala" integer NOT NULL,
    "Codigo" character varying(20) NOT NULL,
    "Descripcion" character varying(200),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_11 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: Puertas_IdPuerta_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Puertas" ALTER COLUMN "IdPuerta" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Puertas_IdPuerta_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Puestos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Puestos" (
    "IdPuesto" integer NOT NULL,
    "Nombre" character varying(100) NOT NULL,
    "Descripcion" character varying(300),
    "SalarioBase" numeric(19,4),
    "IdMoneda" integer,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "Puestos_SalarioBase_check" CHECK ((("SalarioBase" IS NULL) OR ("SalarioBase" >= (0)::numeric))),
    CONSTRAINT "Puestos_check" CHECK (((("SalarioBase" IS NULL) AND ("IdMoneda" IS NULL)) OR ((NOT ("SalarioBase" IS NULL)) AND (NOT ("IdMoneda" IS NULL))))),
    CONSTRAINT ck_auditoria_77 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: Puestos_IdPuesto_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Puestos" ALTER COLUMN "IdPuesto" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Puestos_IdPuesto_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: PuntosDeAcceso; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."PuntosDeAcceso" (
    "IdPuntoAcceso" integer NOT NULL,
    "IdRedInternet" integer NOT NULL,
    "IdTerminal" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "DireccionMAC" character varying(17) NOT NULL,
    "Ubicacion" character varying(200),
    "CapacidadConexiones" integer NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "PuntosDeAcceso_CapacidadConexiones_check" CHECK (("CapacidadConexiones" > 0)),
    CONSTRAINT ck_auditoria_102 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: PuntosDeAcceso_IdPuntoAcceso_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."PuntosDeAcceso" ALTER COLUMN "IdPuntoAcceso" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."PuntosDeAcceso_IdPuntoAcceso_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: RedesDeInternet; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."RedesDeInternet" (
    "IdRedInternet" integer NOT NULL,
    "IdContratoTelecomunicaciones" integer NOT NULL,
    "Nombre" character varying(100) NOT NULL,
    "TipoRed" character varying(20) NOT NULL,
    "AnchoBandaMbps" numeric(10,2) NOT NULL,
    "RangoIP" character varying(50),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "RedesDeInternet_AnchoBandaMbps_check" CHECK (("AnchoBandaMbps" > (0)::numeric)),
    CONSTRAINT ck_auditoria_101 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: RedesDeInternet_IdRedInternet_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."RedesDeInternet" ALTER COLUMN "IdRedInternet" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."RedesDeInternet_IdRedInternet_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: RegistrosDeAccesos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."RegistrosDeAccesos" (
    "IdRegistroAcceso" integer NOT NULL,
    "IdCredencialEmpleado" integer NOT NULL,
    "IdZonaRestringida" integer NOT NULL,
    "FechaHoraAcceso" timestamp(6) without time zone NOT NULL,
    "TipoMovimiento" character varying(15) NOT NULL,
    "Resultado" character varying(30) NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_81 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: RegistrosDeAccesos_IdRegistroAcceso_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."RegistrosDeAccesos" ALTER COLUMN "IdRegistroAcceso" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."RegistrosDeAccesos_IdRegistroAcceso_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: ReservasDeAgencias; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."ReservasDeAgencias" (
    "IdReservaAgencia" integer NOT NULL,
    "IdPasajero" integer NOT NULL,
    "IdAgenteViaje" integer NOT NULL,
    "IdPaqueteViaje" integer,
    "Folio" character varying(40) NOT NULL,
    "FechaHoraReserva" timestamp(6) without time zone NOT NULL,
    "EstadoReserva" character varying(30) DEFAULT 'PENDIENTE'::character varying NOT NULL,
    "IdMoneda" integer NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_67 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "ReservasDeAgencias"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."ReservasDeAgencias" IS 'Regla adoptada: conexion Pasajeros-ReservasDeAgencias. El paquete es opcional como propuesta.';


--
-- Name: ReservasDeAgencias_IdReservaAgencia_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."ReservasDeAgencias" ALTER COLUMN "IdReservaAgencia" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."ReservasDeAgencias_IdReservaAgencia_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: ReservasDeEstacionamientos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."ReservasDeEstacionamientos" (
    "IdReservaEstacionamiento" integer NOT NULL,
    "IdPasajero" integer NOT NULL,
    "IdTarifaEstacionamiento" integer NOT NULL,
    "IdReservaAgencia" integer,
    "FechaHoraReserva" timestamp(6) without time zone NOT NULL,
    "EntradaPrevista" timestamp(6) without time zone NOT NULL,
    "SalidaPrevista" timestamp(6) without time zone NOT NULL,
    "EstadoReserva" character varying(30) DEFAULT 'PENDIENTE'::character varying NOT NULL,
    "UnidadesCobradas" numeric(12,3) NOT NULL,
    "PrecioUnitarioPactado" numeric(19,4) NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "ReservasDeEstacionamientos_PrecioUnitarioPactado_check" CHECK (("PrecioUnitarioPactado" >= (0)::numeric)),
    CONSTRAINT "ReservasDeEstacionamientos_UnidadesCobradas_check" CHECK (("UnidadesCobradas" > (0)::numeric)),
    CONSTRAINT "ReservasDeEstacionamientos_check" CHECK (("SalidaPrevista" > "EntradaPrevista")),
    CONSTRAINT ck_auditoria_73 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "ReservasDeEstacionamientos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."ReservasDeEstacionamientos" IS 'Estacionamiento derivado de la tarifa. IdPasajero es el beneficiario y puede diferir del titular de la reserva de agencia; esta regla evita inferir una DF inexistente. El total se calcula en una vista.';


--
-- Name: ReservasDeEstacionamientos_IdReservaEstacionamiento_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."ReservasDeEstacionamientos" ALTER COLUMN "IdReservaEstacionamiento" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."ReservasDeEstacionamientos_IdReservaEstacionamiento_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: ReservasDeTransportes; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."ReservasDeTransportes" (
    "IdReservaTransporte" integer NOT NULL,
    "IdPasajero" integer NOT NULL,
    "IdServicioTransporte" integer NOT NULL,
    "IdTarifaTransporte" integer NOT NULL,
    "IdReservaAgencia" integer,
    "FechaHoraReserva" timestamp(6) without time zone NOT NULL,
    "CantidadPasajeros" integer NOT NULL,
    "EstadoReserva" character varying(30) DEFAULT 'PENDIENTE'::character varying NOT NULL,
    "PrecioUnitarioPactado" numeric(19,4) NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "ReservasDeTransportes_CantidadPasajeros_check" CHECK (("CantidadPasajeros" > 0)),
    CONSTRAINT "ReservasDeTransportes_PrecioUnitarioPactado_check" CHECK (("PrecioUnitarioPactado" >= (0)::numeric)),
    CONSTRAINT ck_auditoria_72 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "ReservasDeTransportes"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."ReservasDeTransportes" IS 'Servicio de fecha y horario determinados. La tarifa y el servicio deben referirse a la misma ruta. IdPasajero es el beneficiario y puede diferir del titular de la reserva de agencia.';


--
-- Name: ReservasDeTransportes_IdReservaTransporte_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."ReservasDeTransportes" ALTER COLUMN "IdReservaTransporte" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."ReservasDeTransportes_IdReservaTransporte_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Roles; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Roles" (
    "IdRol" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "CK_Roles_CatalogoPortal" CHECK (((("IdRol" = 6) AND (("Nombre")::text = 'Administrador'::text) AND ("Estatus" = true)) OR (("IdRol" = 5) AND (("Nombre")::text = 'Cliente'::text) AND ("Estatus" = true)))),
    CONSTRAINT ck_auditoria_2 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Roles"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Roles" IS 'Catálogo de roles que pueden compartir varios usuarios.';


--
-- Name: Roles_IdRol_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Roles" ALTER COLUMN "IdRol" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Roles_IdRol_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: RutasDeTransportes; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."RutasDeTransportes" (
    "IdRutaTransporte" integer NOT NULL,
    "IdAeropuerto" integer NOT NULL,
    "Nombre" character varying(120) NOT NULL,
    "Origen" character varying(160) NOT NULL,
    "Destino" character varying(160) NOT NULL,
    "DuracionMinutos" integer,
    "DistanciaKm" numeric(9,2),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_58 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "RutasDeTransportes"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."RutasDeTransportes" IS 'Regla adoptada: conexion y cardinalidad con Aeropuertos.';


--
-- Name: RutasDeTransportes_IdRutaTransporte_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."RutasDeTransportes" ALTER COLUMN "IdRutaTransporte" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."RutasDeTransportes_IdRutaTransporte_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Salas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Salas" (
    "IdSala" integer NOT NULL,
    "IdTerminal" integer NOT NULL,
    "Nombre" character varying(60) NOT NULL,
    "Capacidad" integer NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "Salas_Capacidad_check" CHECK (("Capacidad" > 0)),
    CONSTRAINT ck_auditoria_10 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: Salas_IdSala_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Salas" ALTER COLUMN "IdSala" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Salas_IdSala_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: ServiciosDeTransportes; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."ServiciosDeTransportes" (
    "IdServicioTransporte" integer NOT NULL,
    "IdTransporte" integer NOT NULL,
    "IdRutaTransporte" integer NOT NULL,
    "SalidaProgramada" timestamp(6) without time zone NOT NULL,
    "LlegadaProgramada" timestamp(6) without time zone,
    "EstadoServicio" character varying(30) DEFAULT 'PROGRAMADO'::character varying NOT NULL,
    "Observaciones" character varying(300),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_61 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "ServiciosDeTransportes"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."ServiciosDeTransportes" IS 'Viaje en fecha y horario determinados. Regla adoptada para las cardinalidades con Transportes y RutasDeTransportes.';


--
-- Name: ServiciosDeTransportes_IdServicioTransporte_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."ServiciosDeTransportes" ALTER COLUMN "IdServicioTransporte" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."ServiciosDeTransportes_IdServicioTransporte_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: SesionesDeInternet; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."SesionesDeInternet" (
    "IdSesionInternet" integer NOT NULL,
    "IdCliente" integer NOT NULL,
    "IdPuntoAcceso" integer NOT NULL,
    "IdPoliticaAcceso" integer NOT NULL,
    "FechaHoraInicio" timestamp(6) without time zone NOT NULL,
    "FechaHoraFin" timestamp(6) without time zone,
    "DireccionIP" character varying(45),
    "MACDispositivo" character varying(17),
    "ConsumoMB" numeric(14,3) DEFAULT 0 NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "SesionesDeInternet_ConsumoMB_check" CHECK (("ConsumoMB" >= (0)::numeric)),
    CONSTRAINT ck_auditoria_104 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "SesionesDeInternet"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."SesionesDeInternet" IS 'Regla adoptada: cardinalidad Clientes 1:N SesionesDeInternet. Validar que politica y punto de acceso pertenezcan a la misma red.';


--
-- Name: SesionesDeInternet_IdSesionInternet_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."SesionesDeInternet" ALTER COLUMN "IdSesionInternet" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."SesionesDeInternet_IdSesionInternet_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Sucursales; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Sucursales" (
    "IdSucursal" integer NOT NULL,
    "IdAgenciaViaje" integer NOT NULL,
    "IdAeropuerto" integer NOT NULL,
    "Nombre" character varying(100) NOT NULL,
    "Ubicacion" character varying(200),
    "Telefono" character varying(25),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_64 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: Sucursales_IdSucursal_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Sucursales" ALTER COLUMN "IdSucursal" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Sucursales_IdSucursal_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: TarifasDeEstacionamientos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."TarifasDeEstacionamientos" (
    "IdTarifaEstacionamiento" integer NOT NULL,
    "IdEstacionamiento" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "UnidadCobro" character varying(20) NOT NULL,
    "Importe" numeric(19,4) NOT NULL,
    "VigenciaInicio" date NOT NULL,
    "VigenciaFin" date,
    "IdMoneda" integer NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "TarifasDeEstacionamientos_Importe_check" CHECK (("Importe" >= (0)::numeric)),
    CONSTRAINT ck_auditoria_53 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "TarifasDeEstacionamientos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."TarifasDeEstacionamientos" IS 'Regla adoptada: Estacionamientos 1:N TarifasDeEstacionamientos.';


--
-- Name: TarifasDeEstacionamientos_IdTarifaEstacionamiento_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."TarifasDeEstacionamientos" ALTER COLUMN "IdTarifaEstacionamiento" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."TarifasDeEstacionamientos_IdTarifaEstacionamiento_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: TarifasDeTransportes; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."TarifasDeTransportes" (
    "IdTarifaTransporte" integer NOT NULL,
    "IdRutaTransporte" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "Precio" numeric(19,4) NOT NULL,
    "IdMoneda" integer NOT NULL,
    "VigenciaInicio" date NOT NULL,
    "VigenciaFin" date,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "TarifasDeTransportes_Precio_check" CHECK (("Precio" >= (0)::numeric)),
    CONSTRAINT ck_auditoria_60 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TarifasDeTransportes_IdTarifaTransporte_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."TarifasDeTransportes" ALTER COLUMN "IdTarifaTransporte" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."TarifasDeTransportes_IdTarifaTransporte_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: TarifasDeVuelos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."TarifasDeVuelos" (
    "IdTarifaVuelo" integer NOT NULL,
    "IdVuelo" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "PrecioReferencia" numeric(19,4) NOT NULL,
    "IdMoneda" integer NOT NULL,
    "Condiciones" character varying(500),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "TarifasDeVuelos_PrecioReferencia_check" CHECK (("PrecioReferencia" >= (0)::numeric)),
    CONSTRAINT ck_auditoria_33 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "TarifasDeVuelos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."TarifasDeVuelos" IS 'Cada tarifa pertenece a un vuelo. PrecioReferencia puede variar: no determina el precio historico pactado de cada boleto. Moneda debe coincidir con la de la factura de la venta.';


--
-- Name: TarifasDeVuelos_IdTarifaVuelo_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."TarifasDeVuelos" ALTER COLUMN "IdTarifaVuelo" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."TarifasDeVuelos_IdTarifaVuelo_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Telefonos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Telefonos" (
    "IdTelefono" integer NOT NULL,
    "IdLineaTelefonica" integer NOT NULL,
    "IdTerminal" integer NOT NULL,
    "IdDepartamento" integer,
    "NumeroInventario" character varying(40) NOT NULL,
    "Extension" character varying(15),
    "Ubicacion" character varying(180),
    "MarcaModelo" character varying(100),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_99 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Telefonos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Telefonos" IS 'Regla adoptada: cardinalidades con LineasTelefonicas y Departamentos.';


--
-- Name: Telefonos_IdTelefono_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Telefonos" ALTER COLUMN "IdTelefono" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Telefonos_IdTelefono_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Terminales; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Terminales" (
    "IdTerminal" integer NOT NULL,
    "IdAeropuerto" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_9 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: Terminales_IdTerminal_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Terminales" ALTER COLUMN "IdTerminal" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Terminales_IdTerminal_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Tiendas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Tiendas" (
    "IdTienda" integer NOT NULL,
    "IdAeropuerto" integer NOT NULL,
    "IdTipoTienda" integer NOT NULL,
    "IdEmpleadoResponsable" integer,
    "Nombre" character varying(140) NOT NULL,
    "NumeroLocal" character varying(30),
    "Ubicacion" character varying(200),
    "Telefono" character varying(25),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_83 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Tiendas"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Tiendas" IS 'Regla adoptada: la conexion Empleados-Tiendas se propone como responsable de tienda.';


--
-- Name: Tiendas_IdTienda_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Tiendas" ALTER COLUMN "IdTienda" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Tiendas_IdTienda_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: TiposDeAseguradoras; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."TiposDeAseguradoras" (
    "IdTipoAseguradora" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_20 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "TiposDeAseguradoras"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."TiposDeAseguradoras" IS 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.';


--
-- Name: TiposDeAseguradoras_IdTipoAseguradora_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."TiposDeAseguradoras" ALTER COLUMN "IdTipoAseguradora" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."TiposDeAseguradoras_IdTipoAseguradora_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: TiposDeAsientos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."TiposDeAsientos" (
    "IdTipoAsiento" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_14 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "TiposDeAsientos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."TiposDeAsientos" IS 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.';


--
-- Name: TiposDeAsientos_IdTipoAsiento_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."TiposDeAsientos" ALTER COLUMN "IdTipoAsiento" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."TiposDeAsientos_IdTipoAsiento_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: TiposDeCheckIns; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."TiposDeCheckIns" (
    "IdTipoCheckIn" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_18 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "TiposDeCheckIns"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."TiposDeCheckIns" IS 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.';


--
-- Name: TiposDeCheckIns_IdTipoCheckIn_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."TiposDeCheckIns" ALTER COLUMN "IdTipoCheckIn" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."TiposDeCheckIns_IdTipoCheckIn_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: TiposDeClientes; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."TiposDeClientes" (
    "IdTipoCliente" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_24 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "TiposDeClientes"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."TiposDeClientes" IS 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.';


--
-- Name: TiposDeClientes_IdTipoCliente_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."TiposDeClientes" ALTER COLUMN "IdTipoCliente" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."TiposDeClientes_IdTipoCliente_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: TiposDeDocumentaciones; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."TiposDeDocumentaciones" (
    "IdTipoDocumentacion" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_17 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "TiposDeDocumentaciones"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."TiposDeDocumentaciones" IS 'Catalogo de documentaciones especiales: mascotas, instrumentos y paquetes grandes. No clasifica pasaportes ni identificaciones personales.';


--
-- Name: TiposDeDocumentaciones_IdTipoDocumentacion_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."TiposDeDocumentaciones" ALTER COLUMN "IdTipoDocumentacion" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."TiposDeDocumentaciones_IdTipoDocumentacion_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: TiposDeEquipajes; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."TiposDeEquipajes" (
    "IdTipoEquipaje" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_16 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "TiposDeEquipajes"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."TiposDeEquipajes" IS 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.';


--
-- Name: TiposDeEquipajes_IdTipoEquipaje_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."TiposDeEquipajes" ALTER COLUMN "IdTipoEquipaje" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."TiposDeEquipajes_IdTipoEquipaje_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: TiposDeEstacionamientos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."TiposDeEstacionamientos" (
    "IdTipoEstacionamiento" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_21 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "TiposDeEstacionamientos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."TiposDeEstacionamientos" IS 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.';


--
-- Name: TiposDeEstacionamientos_IdTipoEstacionamiento_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."TiposDeEstacionamientos" ALTER COLUMN "IdTipoEstacionamiento" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."TiposDeEstacionamientos_IdTipoEstacionamiento_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: TiposDeIdentificaciones; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."TiposDeIdentificaciones" (
    "IdTipoIdentificacion" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_112 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "TiposDeIdentificaciones"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."TiposDeIdentificaciones" IS 'Tipos de identificacion personal presentada: pasaporte, identificacion oficial, permiso de residencia.';


--
-- Name: TiposDeIdentificaciones_IdTipoIdentificacion_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."TiposDeIdentificaciones" ALTER COLUMN "IdTipoIdentificacion" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."TiposDeIdentificaciones_IdTipoIdentificacion_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: TiposDePagos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."TiposDePagos" (
    "IdTipoPago" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_19 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "TiposDePagos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."TiposDePagos" IS 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.';


--
-- Name: TiposDePagos_IdTipoPago_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."TiposDePagos" ALTER COLUMN "IdTipoPago" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."TiposDePagos_IdTipoPago_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: TiposDeProductos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."TiposDeProductos" (
    "IdTipoProducto" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_25 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "TiposDeProductos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."TiposDeProductos" IS 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.';


--
-- Name: TiposDeProductos_IdTipoProducto_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."TiposDeProductos" ALTER COLUMN "IdTipoProducto" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."TiposDeProductos_IdTipoProducto_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: TiposDeProveedores; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."TiposDeProveedores" (
    "IdTipoProveedor" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_26 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "TiposDeProveedores"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."TiposDeProveedores" IS 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.';


--
-- Name: TiposDeProveedores_IdTipoProveedor_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."TiposDeProveedores" ALTER COLUMN "IdTipoProveedor" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."TiposDeProveedores_IdTipoProveedor_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: TiposDeTiendas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."TiposDeTiendas" (
    "IdTipoTienda" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_23 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "TiposDeTiendas"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."TiposDeTiendas" IS 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.';


--
-- Name: TiposDeTiendas_IdTipoTienda_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."TiposDeTiendas" ALTER COLUMN "IdTipoTienda" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."TiposDeTiendas_IdTipoTienda_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: TiposDeTransportes; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."TiposDeTransportes" (
    "IdTipoTransporte" integer NOT NULL,
    "Nombre" character varying(80) NOT NULL,
    "Descripcion" character varying(250),
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_22 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "TiposDeTransportes"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."TiposDeTransportes" IS 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.';


--
-- Name: TiposDeTransportes_IdTipoTransporte_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."TiposDeTransportes" ALTER COLUMN "IdTipoTransporte" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."TiposDeTransportes_IdTipoTransporte_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Transportes; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Transportes" (
    "IdTransporte" integer NOT NULL,
    "IdTipoTransporte" integer NOT NULL,
    "Placa" character varying(20) NOT NULL,
    "Marca" character varying(60),
    "Modelo" character varying(80),
    "CapacidadPasajeros" integer NOT NULL,
    "NumeroEconomico" character varying(30),
    "IdPaisRegistro" integer NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "Transportes_CapacidadPasajeros_check" CHECK (("CapacidadPasajeros" > 0)),
    CONSTRAINT ck_auditoria_56 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Transportes"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Transportes" IS 'Cada fila representa un vehiculo.';


--
-- Name: Transportes_IdTransporte_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Transportes" ALTER COLUMN "IdTransporte" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Transportes_IdTransporte_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Tripulaciones; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Tripulaciones" (
    "IdTripulacion" integer NOT NULL,
    "IdEmpleado" integer NOT NULL,
    "IdVuelo" integer NOT NULL,
    "Funcion" character varying(80) NOT NULL,
    "FechaHoraAsignacion" timestamp(6) without time zone NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_82 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Tripulaciones"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Tripulaciones" IS 'Cada fila asigna un empleado a un vuelo; respeta Tripulaciones N:1 Empleados y N:1 Vuelos.';


--
-- Name: Tripulaciones_IdTripulacion_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Tripulaciones" ALTER COLUMN "IdTripulacion" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Tripulaciones_IdTripulacion_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: UsosDeEstacionamientos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."UsosDeEstacionamientos" (
    "IdUsoEstacionamiento" integer NOT NULL,
    "IdPasajero" integer NOT NULL,
    "IdEstacionamiento" integer NOT NULL,
    "PlacaVehiculo" character varying(20) NOT NULL,
    "FechaHoraEntrada" timestamp(6) without time zone NOT NULL,
    "FechaHoraSalida" timestamp(6) without time zone,
    "ImporteCobrado" numeric(19,4),
    "IdMoneda" integer NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "UsosDeEstacionamientos_check" CHECK ((("FechaHoraSalida" IS NULL) OR ("FechaHoraSalida" >= "FechaHoraEntrada"))),
    CONSTRAINT ck_auditoria_51 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "UsosDeEstacionamientos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."UsosDeEstacionamientos" IS 'Regla adoptada: tabla asociativa propuesta entre Pasajeros y Estacionamientos.';


--
-- Name: UsosDeEstacionamientos_IdUsoEstacionamiento_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."UsosDeEstacionamientos" ALTER COLUMN "IdUsoEstacionamiento" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."UsosDeEstacionamientos_IdUsoEstacionamiento_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Usuarios; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Usuarios" (
    "IdUsuario" integer NOT NULL,
    "NombreUsuario" character varying(50) NOT NULL,
    "Correo" character varying(150) NOT NULL,
    "ContrasenaHash" character varying(255) NOT NULL,
    "NombreCompleto" character varying(180) NOT NULL,
    "UltimoAcceso" timestamp(6) without time zone,
    "CreadoPor" integer,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "IdRol" integer NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "CK_Usuarios_RolesPortal" CHECK (("IdRol" = ANY (ARRAY[5, 6]))),
    CONSTRAINT ck_auditoria_1 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: Usuarios_IdUsuario_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Usuarios" ALTER COLUMN "IdUsuario" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Usuarios_IdUsuario_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Ventas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Ventas" (
    "IdVenta" integer NOT NULL,
    "IdCliente" integer NOT NULL,
    "FechaHoraVenta" timestamp(6) without time zone NOT NULL,
    "EstadoVenta" character varying(15) DEFAULT 'BORRADOR'::character varying NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "Ventas_EstadoVenta_check" CHECK ((("EstadoVenta")::text = ANY ((ARRAY['BORRADOR'::character varying, 'CONFIRMADA'::character varying, 'ANULADA'::character varying])::text[]))),
    CONSTRAINT ck_auditoria_107 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Ventas"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Ventas" IS 'Supertipo de VentasDeBoletos y VentasDeProductos. Especializacion disjunta y total al confirmar; BORRADOR es un estado transitorio. No unifica Clientes con Pasajeros.';


--
-- Name: VentasDeBoletos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."VentasDeBoletos" (
    "IdVentaBoleto" integer NOT NULL,
    "IdVuelo" integer NOT NULL,
    "IdPago" integer NOT NULL,
    "IdVenta" integer NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_48 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "VentasDeBoletos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."VentasDeBoletos" IS 'Subtipo disjunto de Ventas. Una venta agrupa boletos de un vuelo. IdPago referencia el pago que puede cubrir varias ventas. El comprador se obtiene mediante Ventas.IdCliente.';


--
-- Name: VentasDeBoletos_IdVentaBoleto_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."VentasDeBoletos" ALTER COLUMN "IdVentaBoleto" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."VentasDeBoletos_IdVentaBoleto_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: VentasDeProductos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."VentasDeProductos" (
    "IdVentaProducto" integer NOT NULL,
    "IdVenta" integer NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_90 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "VentasDeProductos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."VentasDeProductos" IS 'Subtipo disjunto de Ventas. Tiendas no se agrega aqui porque esa conexion no fue confirmada; la normalizacion no resuelve por si sola ese alcance operativo.';


--
-- Name: VentasDeProductos_IdVentaProducto_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."VentasDeProductos" ALTER COLUMN "IdVentaProducto" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."VentasDeProductos_IdVentaProducto_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Ventas_IdVenta_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Ventas" ALTER COLUMN "IdVenta" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Ventas_IdVenta_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: Vuelos; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."Vuelos" (
    "IdVuelo" integer NOT NULL,
    "IdAerolinea" integer NOT NULL,
    "IdAeropuertoOrigen" integer NOT NULL,
    "IdAeropuertoDestino" integer NOT NULL,
    "IdAvion" integer NOT NULL,
    "IdSala" integer,
    "NumeroVuelo" character varying(15) NOT NULL,
    "SalidaProgramada" timestamp(6) without time zone NOT NULL,
    "LlegadaProgramada" timestamp(6) without time zone NOT NULL,
    "SalidaReal" timestamp(6) without time zone,
    "LlegadaReal" timestamp(6) without time zone,
    "EstadoVuelo" character varying(30) DEFAULT 'PROGRAMADO'::character varying NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT "Vuelos_check" CHECK (("IdAeropuertoOrigen" <> "IdAeropuertoDestino")),
    CONSTRAINT "Vuelos_check1" CHECK (("LlegadaProgramada" > "SalidaProgramada")),
    CONSTRAINT ck_auditoria_31 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: TABLE "Vuelos"; Type: COMMENT; Schema: dbo; Owner: -
--

COMMENT ON TABLE dbo."Vuelos" IS 'Regla adoptada: Aviones 1:N Vuelos y la conexion directa IdSala. Cada fila representa una salida concreta, no solo un numero recurrente de vuelo.';


--
-- Name: Vuelos_IdVuelo_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."Vuelos" ALTER COLUMN "IdVuelo" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."Vuelos_IdVuelo_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: ZonasRestringidas; Type: TABLE; Schema: dbo; Owner: -
--

CREATE TABLE dbo."ZonasRestringidas" (
    "IdZonaRestringida" integer NOT NULL,
    "IdAeropuerto" integer NOT NULL,
    "Nombre" character varying(100) NOT NULL,
    "Descripcion" character varying(250),
    "NivelAcceso" integer DEFAULT 1 NOT NULL,
    "CreadoPor" integer NOT NULL,
    "FechaCreacion" timestamp(6) without time zone DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'::text) NOT NULL,
    "ModificadoPor" integer,
    "FechaModificacion" timestamp(6) without time zone,
    "EliminadoPor" integer,
    "FechaEliminacion" timestamp(6) without time zone,
    "Estatus" boolean DEFAULT true NOT NULL,
    "BajaLogica" boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_auditoria_13 CHECK (((("ModificadoPor" IS NULL) = ("FechaModificacion" IS NULL)) AND (("EliminadoPor" IS NULL) = ("FechaEliminacion" IS NULL)) AND ((NOT "BajaLogica") OR (("EliminadoPor" IS NOT NULL) AND ("FechaEliminacion" IS NOT NULL))))),
    CONSTRAINT ck_baja_logica CHECK (((NOT "BajaLogica") OR (NOT "Estatus")))
);


--
-- Name: ZonasRestringidas_IdZonaRestringida_seq; Type: SEQUENCE; Schema: dbo; Owner: -
--

ALTER TABLE dbo."ZonasRestringidas" ALTER COLUMN "IdZonaRestringida" ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME dbo."ZonasRestringidas_IdZonaRestringida_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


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
-- Name: AbonosDeEstacionamientos AbonosDeEstacionamientos_NumeroAbono_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AbonosDeEstacionamientos"
    ADD CONSTRAINT "AbonosDeEstacionamientos_NumeroAbono_key" UNIQUE NULLS NOT DISTINCT ("NumeroAbono");


--
-- Name: AbonosDeEstacionamientos AbonosDeEstacionamientos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AbonosDeEstacionamientos"
    ADD CONSTRAINT "AbonosDeEstacionamientos_pkey" PRIMARY KEY ("IdAbonoEstacionamiento");


--
-- Name: AccesosDeEstacionamientos AccesosDeEstacionamientos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AccesosDeEstacionamientos"
    ADD CONSTRAINT "AccesosDeEstacionamientos_pkey" PRIMARY KEY ("IdAccesoEstacionamiento");


--
-- Name: Aduanas Aduanas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aduanas"
    ADD CONSTRAINT "Aduanas_pkey" PRIMARY KEY ("IdAduana");


--
-- Name: Aerolineas Aerolineas_CodigoIATA_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aerolineas"
    ADD CONSTRAINT "Aerolineas_CodigoIATA_key" UNIQUE NULLS NOT DISTINCT ("CodigoIATA");


--
-- Name: Aerolineas Aerolineas_CodigoICAO_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aerolineas"
    ADD CONSTRAINT "Aerolineas_CodigoICAO_key" UNIQUE NULLS NOT DISTINCT ("CodigoICAO");


--
-- Name: Aerolineas Aerolineas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aerolineas"
    ADD CONSTRAINT "Aerolineas_pkey" PRIMARY KEY ("IdAerolinea");


--
-- Name: Aeropuertos Aeropuertos_CodigoIATA_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aeropuertos"
    ADD CONSTRAINT "Aeropuertos_CodigoIATA_key" UNIQUE NULLS NOT DISTINCT ("CodigoIATA");


--
-- Name: Aeropuertos Aeropuertos_CodigoICAO_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aeropuertos"
    ADD CONSTRAINT "Aeropuertos_CodigoICAO_key" UNIQUE NULLS NOT DISTINCT ("CodigoICAO");


--
-- Name: Aeropuertos Aeropuertos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aeropuertos"
    ADD CONSTRAINT "Aeropuertos_pkey" PRIMARY KEY ("IdAeropuerto");


--
-- Name: AgenciasDeViajes AgenciasDeViajes_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AgenciasDeViajes"
    ADD CONSTRAINT "AgenciasDeViajes_pkey" PRIMARY KEY ("IdAgenciaViaje");


--
-- Name: AgentesDeViajes AgentesDeViajes_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AgentesDeViajes"
    ADD CONSTRAINT "AgentesDeViajes_pkey" PRIMARY KEY ("IdAgenteViaje");


--
-- Name: Aseguradoras Aseguradoras_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aseguradoras"
    ADD CONSTRAINT "Aseguradoras_pkey" PRIMARY KEY ("IdAseguradora");


--
-- Name: Asientos Asientos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Asientos"
    ADD CONSTRAINT "Asientos_pkey" PRIMARY KEY ("IdAsiento");


--
-- Name: AsignacionesDePuertas AsignacionesDePuertas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AsignacionesDePuertas"
    ADD CONSTRAINT "AsignacionesDePuertas_pkey" PRIMARY KEY ("IdAsignacionPuerta");


--
-- Name: AutorizacionesDeTransportes AutorizacionesDeTransportes_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AutorizacionesDeTransportes"
    ADD CONSTRAINT "AutorizacionesDeTransportes_pkey" PRIMARY KEY ("IdAutorizacionTransporte");


--
-- Name: Aviones Aviones_Matricula_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aviones"
    ADD CONSTRAINT "Aviones_Matricula_key" UNIQUE NULLS NOT DISTINCT ("Matricula");


--
-- Name: Aviones Aviones_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aviones"
    ADD CONSTRAINT "Aviones_pkey" PRIMARY KEY ("IdAvion");


--
-- Name: BitacorasDeCambios BitacorasDeCambios_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."BitacorasDeCambios"
    ADD CONSTRAINT "BitacorasDeCambios_pkey" PRIMARY KEY ("IdCambio");


--
-- Name: Boletos Boletos_CodigoBoleto_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Boletos"
    ADD CONSTRAINT "Boletos_CodigoBoleto_key" UNIQUE NULLS NOT DISTINCT ("CodigoBoleto");


--
-- Name: Boletos Boletos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Boletos"
    ADD CONSTRAINT "Boletos_pkey" PRIMARY KEY ("IdBoleto");


--
-- Name: CheckIns CheckIns_CodigoEmbarque_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CheckIns"
    ADD CONSTRAINT "CheckIns_CodigoEmbarque_key" UNIQUE NULLS NOT DISTINCT ("CodigoEmbarque");


--
-- Name: CheckIns CheckIns_IdBoleto_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CheckIns"
    ADD CONSTRAINT "CheckIns_IdBoleto_key" UNIQUE NULLS NOT DISTINCT ("IdBoleto");


--
-- Name: CheckIns CheckIns_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CheckIns"
    ADD CONSTRAINT "CheckIns_pkey" PRIMARY KEY ("IdCheckIn");


--
-- Name: Ciudades Ciudades_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Ciudades"
    ADD CONSTRAINT "Ciudades_pkey" PRIMARY KEY ("IdCiudad");


--
-- Name: ClasesDeVuelos ClasesDeVuelos_Nombre_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ClasesDeVuelos"
    ADD CONSTRAINT "ClasesDeVuelos_Nombre_key" UNIQUE NULLS NOT DISTINCT ("Nombre");


--
-- Name: ClasesDeVuelos ClasesDeVuelos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ClasesDeVuelos"
    ADD CONSTRAINT "ClasesDeVuelos_pkey" PRIMARY KEY ("IdClaseVuelo");


--
-- Name: Clientes Clientes_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Clientes"
    ADD CONSTRAINT "Clientes_pkey" PRIMARY KEY ("IdCliente");


--
-- Name: CodigosPostales CodigosPostales_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CodigosPostales"
    ADD CONSTRAINT "CodigosPostales_pkey" PRIMARY KEY ("IdCodigoPostal");


--
-- Name: ComisionesDeAgencias ComisionesDeAgencias_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ComisionesDeAgencias"
    ADD CONSTRAINT "ComisionesDeAgencias_pkey" PRIMARY KEY ("IdComisionAgencia");


--
-- Name: ComprasDeProductos ComprasDeProductos_Folio_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ComprasDeProductos"
    ADD CONSTRAINT "ComprasDeProductos_Folio_key" UNIQUE NULLS NOT DISTINCT ("Folio");


--
-- Name: ComprasDeProductos ComprasDeProductos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ComprasDeProductos"
    ADD CONSTRAINT "ComprasDeProductos_pkey" PRIMARY KEY ("IdCompraProducto");


--
-- Name: Conductores Conductores_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Conductores"
    ADD CONSTRAINT "Conductores_pkey" PRIMARY KEY ("IdConductor");


--
-- Name: ContratosDeTelecomunicaciones ContratosDeTelecomunicaciones_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ContratosDeTelecomunicaciones"
    ADD CONSTRAINT "ContratosDeTelecomunicaciones_pkey" PRIMARY KEY ("IdContratoTelecomunicaciones");


--
-- Name: ConveniosDeAgenciasConAerolineas ConveniosDeAgenciasConAerolineas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ConveniosDeAgenciasConAerolineas"
    ADD CONSTRAINT "ConveniosDeAgenciasConAerolineas_pkey" PRIMARY KEY ("IdConvenioAgenciaAerolinea");


--
-- Name: ConveniosDeEstacionamientos ConveniosDeEstacionamientos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ConveniosDeEstacionamientos"
    ADD CONSTRAINT "ConveniosDeEstacionamientos_pkey" PRIMARY KEY ("IdConvenioEstacionamiento");


--
-- Name: ConveniosDeTransportes ConveniosDeTransportes_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ConveniosDeTransportes"
    ADD CONSTRAINT "ConveniosDeTransportes_pkey" PRIMARY KEY ("IdConvenioTransporte");


--
-- Name: CredencialesDeEmpleados CredencialesDeEmpleados_IdEmpleado_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CredencialesDeEmpleados"
    ADD CONSTRAINT "CredencialesDeEmpleados_IdEmpleado_key" UNIQUE NULLS NOT DISTINCT ("IdEmpleado");


--
-- Name: CredencialesDeEmpleados CredencialesDeEmpleados_NumeroCredencial_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CredencialesDeEmpleados"
    ADD CONSTRAINT "CredencialesDeEmpleados_NumeroCredencial_key" UNIQUE NULLS NOT DISTINCT ("NumeroCredencial");


--
-- Name: CredencialesDeEmpleados CredencialesDeEmpleados_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CredencialesDeEmpleados"
    ADD CONSTRAINT "CredencialesDeEmpleados_pkey" PRIMARY KEY ("IdCredencialEmpleado");


--
-- Name: DatosFiscales DatosFiscales_RFC_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DatosFiscales"
    ADD CONSTRAINT "DatosFiscales_RFC_key" UNIQUE NULLS NOT DISTINCT ("RFC");


--
-- Name: DatosFiscales DatosFiscales_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DatosFiscales"
    ADD CONSTRAINT "DatosFiscales_pkey" PRIMARY KEY ("IdDatosFiscales");


--
-- Name: DefinicionesDePermisos DefinicionesDePermisos_Codigo_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DefinicionesDePermisos"
    ADD CONSTRAINT "DefinicionesDePermisos_Codigo_key" UNIQUE NULLS NOT DISTINCT ("Codigo");


--
-- Name: DefinicionesDePermisos DefinicionesDePermisos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DefinicionesDePermisos"
    ADD CONSTRAINT "DefinicionesDePermisos_pkey" PRIMARY KEY ("IdDefinicionPermiso");


--
-- Name: DepartamentosPuestos DepartamentosPuestos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DepartamentosPuestos"
    ADD CONSTRAINT "DepartamentosPuestos_pkey" PRIMARY KEY ("IdDepartamentoPuesto");


--
-- Name: Departamentos Departamentos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Departamentos"
    ADD CONSTRAINT "Departamentos_pkey" PRIMARY KEY ("IdDepartamento");


--
-- Name: DetallesDeCambios DetallesDeCambios_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeCambios"
    ADD CONSTRAINT "DetallesDeCambios_pkey" PRIMARY KEY ("IdDetalleCambio");


--
-- Name: DetallesDeComprasDeProductos DetallesDeComprasDeProductos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeComprasDeProductos"
    ADD CONSTRAINT "DetallesDeComprasDeProductos_pkey" PRIMARY KEY ("IdDetalleCompraProducto");


--
-- Name: DetallesDeFacturas DetallesDeFacturas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeFacturas"
    ADD CONSTRAINT "DetallesDeFacturas_pkey" PRIMARY KEY ("IdDetalleFactura");


--
-- Name: DetallesDeNotasDeCreditos DetallesDeNotasDeCreditos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeNotasDeCreditos"
    ADD CONSTRAINT "DetallesDeNotasDeCreditos_pkey" PRIMARY KEY ("IdDetalleNotaCredito");


--
-- Name: DetallesDePedidos DetallesDePedidos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDePedidos"
    ADD CONSTRAINT "DetallesDePedidos_pkey" PRIMARY KEY ("IdDetallePedido");


--
-- Name: DetallesDeReservas DetallesDeReservas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeReservas"
    ADD CONSTRAINT "DetallesDeReservas_pkey" PRIMARY KEY ("IdDetalleReserva");


--
-- Name: DetallesDeVentasDeProductos DetallesDeVentasDeProductos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeVentasDeProductos"
    ADD CONSTRAINT "DetallesDeVentasDeProductos_pkey" PRIMARY KEY ("IdDetalleVentaProducto");


--
-- Name: DiasDeSemanas DiasDeSemanas_Nombre_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DiasDeSemanas"
    ADD CONSTRAINT "DiasDeSemanas_Nombre_key" UNIQUE NULLS NOT DISTINCT ("Nombre");


--
-- Name: DiasDeSemanas DiasDeSemanas_Numero_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DiasDeSemanas"
    ADD CONSTRAINT "DiasDeSemanas_Numero_key" UNIQUE NULLS NOT DISTINCT ("Numero");


--
-- Name: DiasDeSemanas DiasDeSemanas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DiasDeSemanas"
    ADD CONSTRAINT "DiasDeSemanas_pkey" PRIMARY KEY ("IdDiaSemana");


--
-- Name: Documentaciones Documentaciones_CodigoDocumentacion_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Documentaciones"
    ADD CONSTRAINT "Documentaciones_CodigoDocumentacion_key" UNIQUE NULLS NOT DISTINCT ("CodigoDocumentacion");


--
-- Name: Documentaciones Documentaciones_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Documentaciones"
    ADD CONSTRAINT "Documentaciones_pkey" PRIMARY KEY ("IdDocumentacion");


--
-- Name: EmpleadosPuestos EmpleadosPuestos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."EmpleadosPuestos"
    ADD CONSTRAINT "EmpleadosPuestos_pkey" PRIMARY KEY ("IdEmpleadoPuesto");


--
-- Name: Empleados Empleados_NumeroEmpleado_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Empleados"
    ADD CONSTRAINT "Empleados_NumeroEmpleado_key" UNIQUE NULLS NOT DISTINCT ("NumeroEmpleado");


--
-- Name: Empleados Empleados_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Empleados"
    ADD CONSTRAINT "Empleados_pkey" PRIMARY KEY ("IdEmpleado");


--
-- Name: Equipajes Equipajes_Etiqueta_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Equipajes"
    ADD CONSTRAINT "Equipajes_Etiqueta_key" UNIQUE NULLS NOT DISTINCT ("Etiqueta");


--
-- Name: Equipajes Equipajes_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Equipajes"
    ADD CONSTRAINT "Equipajes_pkey" PRIMARY KEY ("IdEquipaje");


--
-- Name: Escalas Escalas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Escalas"
    ADD CONSTRAINT "Escalas_pkey" PRIMARY KEY ("IdEscala");


--
-- Name: Estacionamientos Estacionamientos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Estacionamientos"
    ADD CONSTRAINT "Estacionamientos_pkey" PRIMARY KEY ("IdEstacionamiento");


--
-- Name: Estados Estados_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Estados"
    ADD CONSTRAINT "Estados_pkey" PRIMARY KEY ("IdEstado");


--
-- Name: Facturas Facturas_Folio_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Facturas"
    ADD CONSTRAINT "Facturas_Folio_key" UNIQUE NULLS NOT DISTINCT ("Folio");


--
-- Name: Facturas Facturas_IdVenta_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Facturas"
    ADD CONSTRAINT "Facturas_IdVenta_key" UNIQUE NULLS NOT DISTINCT ("IdVenta");


--
-- Name: Facturas Facturas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Facturas"
    ADD CONSTRAINT "Facturas_pkey" PRIMARY KEY ("IdFactura");


--
-- Name: FiltrosDeSeguridad FiltrosDeSeguridad_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."FiltrosDeSeguridad"
    ADD CONSTRAINT "FiltrosDeSeguridad_pkey" PRIMARY KEY ("IdFiltroSeguridad");


--
-- Name: HorariosDias HorariosDias_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."HorariosDias"
    ADD CONSTRAINT "HorariosDias_pkey" PRIMARY KEY ("IdHorarioDia");


--
-- Name: Horarios Horarios_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Horarios"
    ADD CONSTRAINT "Horarios_pkey" PRIMARY KEY ("IdHorario");


--
-- Name: IdentificacionesDePasajeros IdentificacionesDePasajeros_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."IdentificacionesDePasajeros"
    ADD CONSTRAINT "IdentificacionesDePasajeros_pkey" PRIMARY KEY ("IdIdentificacionPasajero");


--
-- Name: ImpuestosDeDetallesDeFacturas ImpuestosDeDetallesDeFacturas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ImpuestosDeDetallesDeFacturas"
    ADD CONSTRAINT "ImpuestosDeDetallesDeFacturas_pkey" PRIMARY KEY ("IdImpuestoDetalleFactura");


--
-- Name: Impuestos Impuestos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Impuestos"
    ADD CONSTRAINT "Impuestos_pkey" PRIMARY KEY ("IdImpuesto");


--
-- Name: LineasTelefonicas LineasTelefonicas_NumeroLinea_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."LineasTelefonicas"
    ADD CONSTRAINT "LineasTelefonicas_NumeroLinea_key" UNIQUE NULLS NOT DISTINCT ("NumeroLinea");


--
-- Name: LineasTelefonicas LineasTelefonicas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."LineasTelefonicas"
    ADD CONSTRAINT "LineasTelefonicas_pkey" PRIMARY KEY ("IdLineaTelefonica");


--
-- Name: Llamadas Llamadas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Llamadas"
    ADD CONSTRAINT "Llamadas_pkey" PRIMARY KEY ("IdLlamada");


--
-- Name: Migraciones Migraciones_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Migraciones"
    ADD CONSTRAINT "Migraciones_pkey" PRIMARY KEY ("IdMigracion");


--
-- Name: Monedas Monedas_CodigoISO3_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Monedas"
    ADD CONSTRAINT "Monedas_CodigoISO3_key" UNIQUE NULLS NOT DISTINCT ("CodigoISO3");


--
-- Name: Monedas Monedas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Monedas"
    ADD CONSTRAINT "Monedas_pkey" PRIMARY KEY ("IdMoneda");


--
-- Name: MotivosDeViajes MotivosDeViajes_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."MotivosDeViajes"
    ADD CONSTRAINT "MotivosDeViajes_pkey" PRIMARY KEY ("IdMotivoViaje");


--
-- Name: NotasDeCreditos NotasDeCreditos_Folio_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."NotasDeCreditos"
    ADD CONSTRAINT "NotasDeCreditos_Folio_key" UNIQUE NULLS NOT DISTINCT ("Folio");


--
-- Name: NotasDeCreditos NotasDeCreditos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."NotasDeCreditos"
    ADD CONSTRAINT "NotasDeCreditos_pkey" PRIMARY KEY ("IdNotaCredito");


--
-- Name: OperacionesDeAerolineasEnTerminales OperacionesDeAerolineasEnTerminales_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."OperacionesDeAerolineasEnTerminales"
    ADD CONSTRAINT "OperacionesDeAerolineasEnTerminales_pkey" PRIMARY KEY ("IdOperacion");


--
-- Name: Pagos Pagos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Pagos"
    ADD CONSTRAINT "Pagos_pkey" PRIMARY KEY ("IdPago");


--
-- Name: Paises Paises_CodigoISO2_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Paises"
    ADD CONSTRAINT "Paises_CodigoISO2_key" UNIQUE NULLS NOT DISTINCT ("CodigoISO2");


--
-- Name: Paises Paises_CodigoISO3_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Paises"
    ADD CONSTRAINT "Paises_CodigoISO3_key" UNIQUE NULLS NOT DISTINCT ("CodigoISO3");


--
-- Name: Paises Paises_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Paises"
    ADD CONSTRAINT "Paises_pkey" PRIMARY KEY ("IdPais");


--
-- Name: PaquetesDeViajes PaquetesDeViajes_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PaquetesDeViajes"
    ADD CONSTRAINT "PaquetesDeViajes_pkey" PRIMARY KEY ("IdPaqueteViaje");


--
-- Name: ParadasDeTransportes ParadasDeTransportes_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ParadasDeTransportes"
    ADD CONSTRAINT "ParadasDeTransportes_pkey" PRIMARY KEY ("IdParadaTransporte");


--
-- Name: Pasajeros Pasajeros_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Pasajeros"
    ADD CONSTRAINT "Pasajeros_pkey" PRIMARY KEY ("IdPasajero");


--
-- Name: Permisos Permisos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Permisos"
    ADD CONSTRAINT "Permisos_pkey" PRIMARY KEY ("IdPermiso");


--
-- Name: Pistas Pistas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Pistas"
    ADD CONSTRAINT "Pistas_pkey" PRIMARY KEY ("IdPista");


--
-- Name: PoliticasDeAccesos PoliticasDeAccesos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PoliticasDeAccesos"
    ADD CONSTRAINT "PoliticasDeAccesos_pkey" PRIMARY KEY ("IdPoliticaAcceso");


--
-- Name: PolizasDeSeguros PolizasDeSeguros_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PolizasDeSeguros"
    ADD CONSTRAINT "PolizasDeSeguros_pkey" PRIMARY KEY ("IdPolizaSeguro");


--
-- Name: Productos Productos_Codigo_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Productos"
    ADD CONSTRAINT "Productos_Codigo_key" UNIQUE NULLS NOT DISTINCT ("Codigo");


--
-- Name: Productos Productos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Productos"
    ADD CONSTRAINT "Productos_pkey" PRIMARY KEY ("IdProducto");


--
-- Name: Proveedores Proveedores_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Proveedores"
    ADD CONSTRAINT "Proveedores_pkey" PRIMARY KEY ("IdProveedor");


--
-- Name: Puertas Puertas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Puertas"
    ADD CONSTRAINT "Puertas_pkey" PRIMARY KEY ("IdPuerta");


--
-- Name: Puestos Puestos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Puestos"
    ADD CONSTRAINT "Puestos_pkey" PRIMARY KEY ("IdPuesto");


--
-- Name: PuntosDeAcceso PuntosDeAcceso_DireccionMAC_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PuntosDeAcceso"
    ADD CONSTRAINT "PuntosDeAcceso_DireccionMAC_key" UNIQUE NULLS NOT DISTINCT ("DireccionMAC");


--
-- Name: PuntosDeAcceso PuntosDeAcceso_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PuntosDeAcceso"
    ADD CONSTRAINT "PuntosDeAcceso_pkey" PRIMARY KEY ("IdPuntoAcceso");


--
-- Name: RedesDeInternet RedesDeInternet_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."RedesDeInternet"
    ADD CONSTRAINT "RedesDeInternet_pkey" PRIMARY KEY ("IdRedInternet");


--
-- Name: RegistrosDeAccesos RegistrosDeAccesos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."RegistrosDeAccesos"
    ADD CONSTRAINT "RegistrosDeAccesos_pkey" PRIMARY KEY ("IdRegistroAcceso");


--
-- Name: ReservasDeAgencias ReservasDeAgencias_Folio_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeAgencias"
    ADD CONSTRAINT "ReservasDeAgencias_Folio_key" UNIQUE NULLS NOT DISTINCT ("Folio");


--
-- Name: ReservasDeAgencias ReservasDeAgencias_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeAgencias"
    ADD CONSTRAINT "ReservasDeAgencias_pkey" PRIMARY KEY ("IdReservaAgencia");


--
-- Name: ReservasDeEstacionamientos ReservasDeEstacionamientos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeEstacionamientos"
    ADD CONSTRAINT "ReservasDeEstacionamientos_pkey" PRIMARY KEY ("IdReservaEstacionamiento");


--
-- Name: ReservasDeTransportes ReservasDeTransportes_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeTransportes"
    ADD CONSTRAINT "ReservasDeTransportes_pkey" PRIMARY KEY ("IdReservaTransporte");


--
-- Name: Roles Roles_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Roles"
    ADD CONSTRAINT "Roles_pkey" PRIMARY KEY ("IdRol");


--
-- Name: RutasDeTransportes RutasDeTransportes_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."RutasDeTransportes"
    ADD CONSTRAINT "RutasDeTransportes_pkey" PRIMARY KEY ("IdRutaTransporte");


--
-- Name: Salas Salas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Salas"
    ADD CONSTRAINT "Salas_pkey" PRIMARY KEY ("IdSala");


--
-- Name: ServiciosDeTransportes ServiciosDeTransportes_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ServiciosDeTransportes"
    ADD CONSTRAINT "ServiciosDeTransportes_pkey" PRIMARY KEY ("IdServicioTransporte");


--
-- Name: SesionesDeInternet SesionesDeInternet_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."SesionesDeInternet"
    ADD CONSTRAINT "SesionesDeInternet_pkey" PRIMARY KEY ("IdSesionInternet");


--
-- Name: Sucursales Sucursales_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Sucursales"
    ADD CONSTRAINT "Sucursales_pkey" PRIMARY KEY ("IdSucursal");


--
-- Name: TarifasDeEstacionamientos TarifasDeEstacionamientos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TarifasDeEstacionamientos"
    ADD CONSTRAINT "TarifasDeEstacionamientos_pkey" PRIMARY KEY ("IdTarifaEstacionamiento");


--
-- Name: TarifasDeTransportes TarifasDeTransportes_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TarifasDeTransportes"
    ADD CONSTRAINT "TarifasDeTransportes_pkey" PRIMARY KEY ("IdTarifaTransporte");


--
-- Name: TarifasDeVuelos TarifasDeVuelos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TarifasDeVuelos"
    ADD CONSTRAINT "TarifasDeVuelos_pkey" PRIMARY KEY ("IdTarifaVuelo");


--
-- Name: Telefonos Telefonos_NumeroInventario_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Telefonos"
    ADD CONSTRAINT "Telefonos_NumeroInventario_key" UNIQUE NULLS NOT DISTINCT ("NumeroInventario");


--
-- Name: Telefonos Telefonos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Telefonos"
    ADD CONSTRAINT "Telefonos_pkey" PRIMARY KEY ("IdTelefono");


--
-- Name: Terminales Terminales_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Terminales"
    ADD CONSTRAINT "Terminales_pkey" PRIMARY KEY ("IdTerminal");


--
-- Name: Tiendas Tiendas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Tiendas"
    ADD CONSTRAINT "Tiendas_pkey" PRIMARY KEY ("IdTienda");


--
-- Name: TiposDeAseguradoras TiposDeAseguradoras_Nombre_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeAseguradoras"
    ADD CONSTRAINT "TiposDeAseguradoras_Nombre_key" UNIQUE NULLS NOT DISTINCT ("Nombre");


--
-- Name: TiposDeAseguradoras TiposDeAseguradoras_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeAseguradoras"
    ADD CONSTRAINT "TiposDeAseguradoras_pkey" PRIMARY KEY ("IdTipoAseguradora");


--
-- Name: TiposDeAsientos TiposDeAsientos_Nombre_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeAsientos"
    ADD CONSTRAINT "TiposDeAsientos_Nombre_key" UNIQUE NULLS NOT DISTINCT ("Nombre");


--
-- Name: TiposDeAsientos TiposDeAsientos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeAsientos"
    ADD CONSTRAINT "TiposDeAsientos_pkey" PRIMARY KEY ("IdTipoAsiento");


--
-- Name: TiposDeCheckIns TiposDeCheckIns_Nombre_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeCheckIns"
    ADD CONSTRAINT "TiposDeCheckIns_Nombre_key" UNIQUE NULLS NOT DISTINCT ("Nombre");


--
-- Name: TiposDeCheckIns TiposDeCheckIns_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeCheckIns"
    ADD CONSTRAINT "TiposDeCheckIns_pkey" PRIMARY KEY ("IdTipoCheckIn");


--
-- Name: TiposDeClientes TiposDeClientes_Nombre_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeClientes"
    ADD CONSTRAINT "TiposDeClientes_Nombre_key" UNIQUE NULLS NOT DISTINCT ("Nombre");


--
-- Name: TiposDeClientes TiposDeClientes_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeClientes"
    ADD CONSTRAINT "TiposDeClientes_pkey" PRIMARY KEY ("IdTipoCliente");


--
-- Name: TiposDeDocumentaciones TiposDeDocumentaciones_Nombre_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeDocumentaciones"
    ADD CONSTRAINT "TiposDeDocumentaciones_Nombre_key" UNIQUE NULLS NOT DISTINCT ("Nombre");


--
-- Name: TiposDeDocumentaciones TiposDeDocumentaciones_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeDocumentaciones"
    ADD CONSTRAINT "TiposDeDocumentaciones_pkey" PRIMARY KEY ("IdTipoDocumentacion");


--
-- Name: TiposDeEquipajes TiposDeEquipajes_Nombre_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeEquipajes"
    ADD CONSTRAINT "TiposDeEquipajes_Nombre_key" UNIQUE NULLS NOT DISTINCT ("Nombre");


--
-- Name: TiposDeEquipajes TiposDeEquipajes_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeEquipajes"
    ADD CONSTRAINT "TiposDeEquipajes_pkey" PRIMARY KEY ("IdTipoEquipaje");


--
-- Name: TiposDeEstacionamientos TiposDeEstacionamientos_Nombre_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeEstacionamientos"
    ADD CONSTRAINT "TiposDeEstacionamientos_Nombre_key" UNIQUE NULLS NOT DISTINCT ("Nombre");


--
-- Name: TiposDeEstacionamientos TiposDeEstacionamientos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeEstacionamientos"
    ADD CONSTRAINT "TiposDeEstacionamientos_pkey" PRIMARY KEY ("IdTipoEstacionamiento");


--
-- Name: TiposDeIdentificaciones TiposDeIdentificaciones_Nombre_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeIdentificaciones"
    ADD CONSTRAINT "TiposDeIdentificaciones_Nombre_key" UNIQUE NULLS NOT DISTINCT ("Nombre");


--
-- Name: TiposDeIdentificaciones TiposDeIdentificaciones_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeIdentificaciones"
    ADD CONSTRAINT "TiposDeIdentificaciones_pkey" PRIMARY KEY ("IdTipoIdentificacion");


--
-- Name: TiposDePagos TiposDePagos_Nombre_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDePagos"
    ADD CONSTRAINT "TiposDePagos_Nombre_key" UNIQUE NULLS NOT DISTINCT ("Nombre");


--
-- Name: TiposDePagos TiposDePagos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDePagos"
    ADD CONSTRAINT "TiposDePagos_pkey" PRIMARY KEY ("IdTipoPago");


--
-- Name: TiposDeProductos TiposDeProductos_Nombre_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeProductos"
    ADD CONSTRAINT "TiposDeProductos_Nombre_key" UNIQUE NULLS NOT DISTINCT ("Nombre");


--
-- Name: TiposDeProductos TiposDeProductos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeProductos"
    ADD CONSTRAINT "TiposDeProductos_pkey" PRIMARY KEY ("IdTipoProducto");


--
-- Name: TiposDeProveedores TiposDeProveedores_Nombre_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeProveedores"
    ADD CONSTRAINT "TiposDeProveedores_Nombre_key" UNIQUE NULLS NOT DISTINCT ("Nombre");


--
-- Name: TiposDeProveedores TiposDeProveedores_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeProveedores"
    ADD CONSTRAINT "TiposDeProveedores_pkey" PRIMARY KEY ("IdTipoProveedor");


--
-- Name: TiposDeTiendas TiposDeTiendas_Nombre_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeTiendas"
    ADD CONSTRAINT "TiposDeTiendas_Nombre_key" UNIQUE NULLS NOT DISTINCT ("Nombre");


--
-- Name: TiposDeTiendas TiposDeTiendas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeTiendas"
    ADD CONSTRAINT "TiposDeTiendas_pkey" PRIMARY KEY ("IdTipoTienda");


--
-- Name: TiposDeTransportes TiposDeTransportes_Nombre_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeTransportes"
    ADD CONSTRAINT "TiposDeTransportes_Nombre_key" UNIQUE NULLS NOT DISTINCT ("Nombre");


--
-- Name: TiposDeTransportes TiposDeTransportes_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeTransportes"
    ADD CONSTRAINT "TiposDeTransportes_pkey" PRIMARY KEY ("IdTipoTransporte");


--
-- Name: Transportes Transportes_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Transportes"
    ADD CONSTRAINT "Transportes_pkey" PRIMARY KEY ("IdTransporte");


--
-- Name: Tripulaciones Tripulaciones_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Tripulaciones"
    ADD CONSTRAINT "Tripulaciones_pkey" PRIMARY KEY ("IdTripulacion");


--
-- Name: UsosDeEstacionamientos UsosDeEstacionamientos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."UsosDeEstacionamientos"
    ADD CONSTRAINT "UsosDeEstacionamientos_pkey" PRIMARY KEY ("IdUsoEstacionamiento");


--
-- Name: Usuarios Usuarios_Correo_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Usuarios"
    ADD CONSTRAINT "Usuarios_Correo_key" UNIQUE NULLS NOT DISTINCT ("Correo");


--
-- Name: Usuarios Usuarios_NombreUsuario_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Usuarios"
    ADD CONSTRAINT "Usuarios_NombreUsuario_key" UNIQUE NULLS NOT DISTINCT ("NombreUsuario");


--
-- Name: Usuarios Usuarios_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Usuarios"
    ADD CONSTRAINT "Usuarios_pkey" PRIMARY KEY ("IdUsuario");


--
-- Name: VentasDeBoletos VentasDeBoletos_IdVenta_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."VentasDeBoletos"
    ADD CONSTRAINT "VentasDeBoletos_IdVenta_key" UNIQUE NULLS NOT DISTINCT ("IdVenta");


--
-- Name: VentasDeBoletos VentasDeBoletos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."VentasDeBoletos"
    ADD CONSTRAINT "VentasDeBoletos_pkey" PRIMARY KEY ("IdVentaBoleto");


--
-- Name: VentasDeProductos VentasDeProductos_IdVenta_key; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."VentasDeProductos"
    ADD CONSTRAINT "VentasDeProductos_IdVenta_key" UNIQUE NULLS NOT DISTINCT ("IdVenta");


--
-- Name: VentasDeProductos VentasDeProductos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."VentasDeProductos"
    ADD CONSTRAINT "VentasDeProductos_pkey" PRIMARY KEY ("IdVentaProducto");


--
-- Name: Ventas Ventas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Ventas"
    ADD CONSTRAINT "Ventas_pkey" PRIMARY KEY ("IdVenta");


--
-- Name: Vuelos Vuelos_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Vuelos"
    ADD CONSTRAINT "Vuelos_pkey" PRIMARY KEY ("IdVuelo");


--
-- Name: ZonasRestringidas ZonasRestringidas_pkey; Type: CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ZonasRestringidas"
    ADD CONSTRAINT "ZonasRestringidas_pkey" PRIMARY KEY ("IdZonaRestringida");


--
-- Name: IX_Usuarios_IdRol; Type: INDEX; Schema: dbo; Owner: -
--

CREATE INDEX "IX_Usuarios_IdRol" ON dbo."Usuarios" USING btree ("IdRol");


--
-- Name: UX_Pasajeros_IdUsuario; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX "UX_Pasajeros_IdUsuario" ON dbo."Pasajeros" USING btree ("IdUsuario") WHERE ("IdUsuario" IS NOT NULL);


--
-- Name: ix_106_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_106_0 ON dbo."DetallesDeCambios" USING btree ("IdCambio", "NombreColumna") NULLS NOT DISTINCT;


--
-- Name: ix_109_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_109_0 ON dbo."HorariosDias" USING btree ("IdHorario", "IdDiaSemana") NULLS NOT DISTINCT;


--
-- Name: ix_10_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_10_0 ON dbo."Salas" USING btree ("IdTerminal", "Nombre") NULLS NOT DISTINCT;


--
-- Name: ix_110_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_110_0 ON dbo."CodigosPostales" USING btree ("IdCiudad", "Codigo") NULLS NOT DISTINCT;


--
-- Name: ix_113_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_113_0 ON dbo."IdentificacionesDePasajeros" USING btree ("IdTipoIdentificacion", "IdPaisEmisor", "AutoridadEmisora", "NumeroIdentificacion") NULLS NOT DISTINCT;


--
-- Name: ix_11_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_11_0 ON dbo."Puertas" USING btree ("IdSala", "Codigo") NULLS NOT DISTINCT;


--
-- Name: ix_12_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_12_0 ON dbo."Pistas" USING btree ("IdAeropuerto", "Codigo") NULLS NOT DISTINCT;


--
-- Name: ix_28_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_28_0 ON dbo."OperacionesDeAerolineasEnTerminales" USING btree ("IdTerminal", "IdAerolinea", "FechaInicio") NULLS NOT DISTINCT;


--
-- Name: ix_30_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_30_0 ON dbo."Asientos" USING btree ("IdAvion", "Numero") NULLS NOT DISTINCT;


--
-- Name: ix_31_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_31_0 ON dbo."Vuelos" USING btree ("IdAerolinea", "NumeroVuelo", "SalidaProgramada") NULLS NOT DISTINCT;


--
-- Name: ix_32_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_32_0 ON dbo."Escalas" USING btree ("IdVuelo", "Orden") NULLS NOT DISTINCT;


--
-- Name: ix_3_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_3_0 ON dbo."Permisos" USING btree ("IdRol", "IdDefinicionPermiso") NULLS NOT DISTINCT;


--
-- Name: ix_45_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_45_0 ON dbo."PolizasDeSeguros" USING btree ("IdAseguradora", "NumeroPoliza") NULLS NOT DISTINCT;


--
-- Name: ix_56_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_56_0 ON dbo."Transportes" USING btree ("IdPaisRegistro", "Placa") NULLS NOT DISTINCT;


--
-- Name: ix_57_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_57_0 ON dbo."Conductores" USING btree ("IdPaisEmisor", "AutoridadEmisora", "NumeroLicencia") NULLS NOT DISTINCT;


--
-- Name: ix_59_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_59_0 ON dbo."ParadasDeTransportes" USING btree ("IdRutaTransporte", "Orden") NULLS NOT DISTINCT;


--
-- Name: ix_62_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_62_0 ON dbo."AutorizacionesDeTransportes" USING btree ("IdAeropuerto", "NumeroAutorizacion") NULLS NOT DISTINCT;


--
-- Name: ix_6_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_6_0 ON dbo."Estados" USING btree ("IdPais", "Nombre") NULLS NOT DISTINCT;


--
-- Name: ix_78_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_78_0 ON dbo."DepartamentosPuestos" USING btree ("IdDepartamento", "IdPuesto") NULLS NOT DISTINCT;


--
-- Name: ix_79_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_79_0 ON dbo."EmpleadosPuestos" USING btree ("IdEmpleado", "IdPuesto", "FechaInicio") NULLS NOT DISTINCT;


--
-- Name: ix_7_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_7_0 ON dbo."Ciudades" USING btree ("IdEstado", "Nombre") NULLS NOT DISTINCT;


--
-- Name: ix_82_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_82_0 ON dbo."Tripulaciones" USING btree ("IdEmpleado", "IdVuelo") NULLS NOT DISTINCT;


--
-- Name: ix_88_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_88_0 ON dbo."DetallesDePedidos" USING btree ("IdTienda", "IdCompraProducto") NULLS NOT DISTINCT;


--
-- Name: ix_92_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_92_0 ON dbo."DetallesDeFacturas" USING btree ("IdFactura", "NumeroLinea") NULLS NOT DISTINCT;


--
-- Name: ix_94_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_94_0 ON dbo."DetallesDeNotasDeCreditos" USING btree ("IdNotaCredito", "IdDetalleFactura") NULLS NOT DISTINCT;


--
-- Name: ix_96_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_96_0 ON dbo."ImpuestosDeDetallesDeFacturas" USING btree ("IdDetalleFactura", "IdImpuesto") NULLS NOT DISTINCT;


--
-- Name: ix_97_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_97_0 ON dbo."ContratosDeTelecomunicaciones" USING btree ("IdProveedor", "NumeroContrato") NULLS NOT DISTINCT;


--
-- Name: ix_9_0; Type: INDEX; Schema: dbo; Owner: -
--

CREATE UNIQUE INDEX ix_9_0 ON dbo."Terminales" USING btree ("IdAeropuerto", "Nombre") NULLS NOT DISTINCT;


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


--
-- Name: Boletos Boletos_IdTipoEquipajeReserva_fkey; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Boletos"
    ADD CONSTRAINT "Boletos_IdTipoEquipajeReserva_fkey" FOREIGN KEY ("IdTipoEquipajeReserva") REFERENCES dbo."TiposDeEquipajes"("IdTipoEquipaje");


--
-- Name: Usuarios FK_Usuarios_Roles; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Usuarios"
    ADD CONSTRAINT "FK_Usuarios_Roles" FOREIGN KEY ("IdRol") REFERENCES dbo."Roles"("IdRol");


--
-- Name: Pasajeros Pasajeros_IdUsuario_fkey; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Pasajeros"
    ADD CONSTRAINT "Pasajeros_IdUsuario_fkey" FOREIGN KEY ("IdUsuario") REFERENCES dbo."Usuarios"("IdUsuario");


--
-- Name: Usuarios fk_001; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Usuarios"
    ADD CONSTRAINT fk_001 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Permisos fk_003; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Permisos"
    ADD CONSTRAINT fk_003 FOREIGN KEY ("IdRol") REFERENCES dbo."Roles"("IdRol") DEFERRABLE;


--
-- Name: Permisos fk_004; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Permisos"
    ADD CONSTRAINT fk_004 FOREIGN KEY ("IdDefinicionPermiso") REFERENCES dbo."DefinicionesDePermisos"("IdDefinicionPermiso") DEFERRABLE;


--
-- Name: BitacorasDeCambios fk_005; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."BitacorasDeCambios"
    ADD CONSTRAINT fk_005 FOREIGN KEY ("UsuarioAccion") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Estados fk_006; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Estados"
    ADD CONSTRAINT fk_006 FOREIGN KEY ("IdPais") REFERENCES dbo."Paises"("IdPais") DEFERRABLE;


--
-- Name: Ciudades fk_007; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Ciudades"
    ADD CONSTRAINT fk_007 FOREIGN KEY ("IdEstado") REFERENCES dbo."Estados"("IdEstado") DEFERRABLE;


--
-- Name: Aeropuertos fk_008; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aeropuertos"
    ADD CONSTRAINT fk_008 FOREIGN KEY ("IdCiudad") REFERENCES dbo."Ciudades"("IdCiudad") DEFERRABLE;


--
-- Name: Terminales fk_009; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Terminales"
    ADD CONSTRAINT fk_009 FOREIGN KEY ("IdAeropuerto") REFERENCES dbo."Aeropuertos"("IdAeropuerto") DEFERRABLE;


--
-- Name: Salas fk_010; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Salas"
    ADD CONSTRAINT fk_010 FOREIGN KEY ("IdTerminal") REFERENCES dbo."Terminales"("IdTerminal") DEFERRABLE;


--
-- Name: Puertas fk_011; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Puertas"
    ADD CONSTRAINT fk_011 FOREIGN KEY ("IdSala") REFERENCES dbo."Salas"("IdSala") DEFERRABLE;


--
-- Name: Pistas fk_012; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Pistas"
    ADD CONSTRAINT fk_012 FOREIGN KEY ("IdAeropuerto") REFERENCES dbo."Aeropuertos"("IdAeropuerto") DEFERRABLE;


--
-- Name: ZonasRestringidas fk_013; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ZonasRestringidas"
    ADD CONSTRAINT fk_013 FOREIGN KEY ("IdAeropuerto") REFERENCES dbo."Aeropuertos"("IdAeropuerto") DEFERRABLE;


--
-- Name: OperacionesDeAerolineasEnTerminales fk_014; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."OperacionesDeAerolineasEnTerminales"
    ADD CONSTRAINT fk_014 FOREIGN KEY ("IdTerminal") REFERENCES dbo."Terminales"("IdTerminal") DEFERRABLE;


--
-- Name: OperacionesDeAerolineasEnTerminales fk_015; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."OperacionesDeAerolineasEnTerminales"
    ADD CONSTRAINT fk_015 FOREIGN KEY ("IdAerolinea") REFERENCES dbo."Aerolineas"("IdAerolinea") DEFERRABLE;


--
-- Name: Asientos fk_016; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Asientos"
    ADD CONSTRAINT fk_016 FOREIGN KEY ("IdAvion") REFERENCES dbo."Aviones"("IdAvion") DEFERRABLE;


--
-- Name: Asientos fk_017; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Asientos"
    ADD CONSTRAINT fk_017 FOREIGN KEY ("IdTipoAsiento") REFERENCES dbo."TiposDeAsientos"("IdTipoAsiento") DEFERRABLE;


--
-- Name: Asientos fk_018; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Asientos"
    ADD CONSTRAINT fk_018 FOREIGN KEY ("IdClaseVuelo") REFERENCES dbo."ClasesDeVuelos"("IdClaseVuelo") DEFERRABLE;


--
-- Name: Vuelos fk_019; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Vuelos"
    ADD CONSTRAINT fk_019 FOREIGN KEY ("IdAerolinea") REFERENCES dbo."Aerolineas"("IdAerolinea") DEFERRABLE;


--
-- Name: Vuelos fk_020; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Vuelos"
    ADD CONSTRAINT fk_020 FOREIGN KEY ("IdAeropuertoOrigen") REFERENCES dbo."Aeropuertos"("IdAeropuerto") DEFERRABLE;


--
-- Name: Vuelos fk_021; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Vuelos"
    ADD CONSTRAINT fk_021 FOREIGN KEY ("IdAeropuertoDestino") REFERENCES dbo."Aeropuertos"("IdAeropuerto") DEFERRABLE;


--
-- Name: Vuelos fk_022; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Vuelos"
    ADD CONSTRAINT fk_022 FOREIGN KEY ("IdAvion") REFERENCES dbo."Aviones"("IdAvion") DEFERRABLE;


--
-- Name: Vuelos fk_023; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Vuelos"
    ADD CONSTRAINT fk_023 FOREIGN KEY ("IdSala") REFERENCES dbo."Salas"("IdSala") DEFERRABLE;


--
-- Name: Escalas fk_024; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Escalas"
    ADD CONSTRAINT fk_024 FOREIGN KEY ("IdVuelo") REFERENCES dbo."Vuelos"("IdVuelo") DEFERRABLE;


--
-- Name: TarifasDeVuelos fk_025; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TarifasDeVuelos"
    ADD CONSTRAINT fk_025 FOREIGN KEY ("IdVuelo") REFERENCES dbo."Vuelos"("IdVuelo") DEFERRABLE;


--
-- Name: TarifasDeVuelos fk_026; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TarifasDeVuelos"
    ADD CONSTRAINT fk_026 FOREIGN KEY ("IdMoneda") REFERENCES dbo."Monedas"("IdMoneda") DEFERRABLE;


--
-- Name: AsignacionesDePuertas fk_027; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AsignacionesDePuertas"
    ADD CONSTRAINT fk_027 FOREIGN KEY ("IdVuelo") REFERENCES dbo."Vuelos"("IdVuelo") DEFERRABLE;


--
-- Name: AsignacionesDePuertas fk_028; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AsignacionesDePuertas"
    ADD CONSTRAINT fk_028 FOREIGN KEY ("IdPuerta") REFERENCES dbo."Puertas"("IdPuerta") DEFERRABLE;


--
-- Name: Pasajeros fk_029; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Pasajeros"
    ADD CONSTRAINT fk_029 FOREIGN KEY ("IdDatosFiscales") REFERENCES dbo."DatosFiscales"("IdDatosFiscales") DEFERRABLE;


--
-- Name: MotivosDeViajes fk_030; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."MotivosDeViajes"
    ADD CONSTRAINT fk_030 FOREIGN KEY ("IdPasajero") REFERENCES dbo."Pasajeros"("IdPasajero") DEFERRABLE;


--
-- Name: Equipajes fk_031; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Equipajes"
    ADD CONSTRAINT fk_031 FOREIGN KEY ("IdCheckIn") REFERENCES dbo."CheckIns"("IdCheckIn") DEFERRABLE;


--
-- Name: Equipajes fk_032; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Equipajes"
    ADD CONSTRAINT fk_032 FOREIGN KEY ("IdTipoEquipaje") REFERENCES dbo."TiposDeEquipajes"("IdTipoEquipaje") DEFERRABLE;


--
-- Name: Documentaciones fk_033; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Documentaciones"
    ADD CONSTRAINT fk_033 FOREIGN KEY ("IdBoleto") REFERENCES dbo."Boletos"("IdBoleto") DEFERRABLE;


--
-- Name: Documentaciones fk_034; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Documentaciones"
    ADD CONSTRAINT fk_034 FOREIGN KEY ("IdTipoDocumentacion") REFERENCES dbo."TiposDeDocumentaciones"("IdTipoDocumentacion") DEFERRABLE;


--
-- Name: Boletos fk_035; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Boletos"
    ADD CONSTRAINT fk_035 FOREIGN KEY ("IdPasajero") REFERENCES dbo."Pasajeros"("IdPasajero") DEFERRABLE;


--
-- Name: Boletos fk_036; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Boletos"
    ADD CONSTRAINT fk_036 FOREIGN KEY ("IdVentaBoleto") REFERENCES dbo."VentasDeBoletos"("IdVentaBoleto") DEFERRABLE;


--
-- Name: Boletos fk_037; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Boletos"
    ADD CONSTRAINT fk_037 FOREIGN KEY ("IdTarifaVuelo") REFERENCES dbo."TarifasDeVuelos"("IdTarifaVuelo") DEFERRABLE;


--
-- Name: Boletos fk_038; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Boletos"
    ADD CONSTRAINT fk_038 FOREIGN KEY ("IdAsiento") REFERENCES dbo."Asientos"("IdAsiento") DEFERRABLE;


--
-- Name: CheckIns fk_039; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CheckIns"
    ADD CONSTRAINT fk_039 FOREIGN KEY ("IdBoleto") REFERENCES dbo."Boletos"("IdBoleto") DEFERRABLE;


--
-- Name: CheckIns fk_040; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CheckIns"
    ADD CONSTRAINT fk_040 FOREIGN KEY ("IdTipoCheckIn") REFERENCES dbo."TiposDeCheckIns"("IdTipoCheckIn") DEFERRABLE;


--
-- Name: CheckIns fk_041; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CheckIns"
    ADD CONSTRAINT fk_041 FOREIGN KEY ("IdIdentificacionPasajero") REFERENCES dbo."IdentificacionesDePasajeros"("IdIdentificacionPasajero") DEFERRABLE;


--
-- Name: FiltrosDeSeguridad fk_042; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."FiltrosDeSeguridad"
    ADD CONSTRAINT fk_042 FOREIGN KEY ("IdPasajero") REFERENCES dbo."Pasajeros"("IdPasajero") DEFERRABLE;


--
-- Name: Migraciones fk_043; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Migraciones"
    ADD CONSTRAINT fk_043 FOREIGN KEY ("IdPasajero") REFERENCES dbo."Pasajeros"("IdPasajero") DEFERRABLE;


--
-- Name: Aseguradoras fk_044; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aseguradoras"
    ADD CONSTRAINT fk_044 FOREIGN KEY ("IdTipoAseguradora") REFERENCES dbo."TiposDeAseguradoras"("IdTipoAseguradora") DEFERRABLE;


--
-- Name: PolizasDeSeguros fk_045; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PolizasDeSeguros"
    ADD CONSTRAINT fk_045 FOREIGN KEY ("IdBoleto") REFERENCES dbo."Boletos"("IdBoleto") DEFERRABLE;


--
-- Name: PolizasDeSeguros fk_046; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PolizasDeSeguros"
    ADD CONSTRAINT fk_046 FOREIGN KEY ("IdAseguradora") REFERENCES dbo."Aseguradoras"("IdAseguradora") DEFERRABLE;


--
-- Name: PolizasDeSeguros fk_047; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PolizasDeSeguros"
    ADD CONSTRAINT fk_047 FOREIGN KEY ("IdMoneda") REFERENCES dbo."Monedas"("IdMoneda") DEFERRABLE;


--
-- Name: Pagos fk_048; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Pagos"
    ADD CONSTRAINT fk_048 FOREIGN KEY ("IdTipoPago") REFERENCES dbo."TiposDePagos"("IdTipoPago") DEFERRABLE;


--
-- Name: Pagos fk_049; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Pagos"
    ADD CONSTRAINT fk_049 FOREIGN KEY ("IdMoneda") REFERENCES dbo."Monedas"("IdMoneda") DEFERRABLE;


--
-- Name: Facturas fk_050; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Facturas"
    ADD CONSTRAINT fk_050 FOREIGN KEY ("IdDatosFiscales") REFERENCES dbo."DatosFiscales"("IdDatosFiscales") DEFERRABLE;


--
-- Name: Facturas fk_051; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Facturas"
    ADD CONSTRAINT fk_051 FOREIGN KEY ("IdMoneda") REFERENCES dbo."Monedas"("IdMoneda") DEFERRABLE;


--
-- Name: Facturas fk_052; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Facturas"
    ADD CONSTRAINT fk_052 FOREIGN KEY ("IdVenta") REFERENCES dbo."Ventas"("IdVenta") DEFERRABLE;


--
-- Name: VentasDeBoletos fk_053; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."VentasDeBoletos"
    ADD CONSTRAINT fk_053 FOREIGN KEY ("IdVuelo") REFERENCES dbo."Vuelos"("IdVuelo") DEFERRABLE;


--
-- Name: VentasDeBoletos fk_054; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."VentasDeBoletos"
    ADD CONSTRAINT fk_054 FOREIGN KEY ("IdPago") REFERENCES dbo."Pagos"("IdPago") DEFERRABLE;


--
-- Name: VentasDeBoletos fk_055; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."VentasDeBoletos"
    ADD CONSTRAINT fk_055 FOREIGN KEY ("IdVenta") REFERENCES dbo."Ventas"("IdVenta") DEFERRABLE;


--
-- Name: Aduanas fk_056; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aduanas"
    ADD CONSTRAINT fk_056 FOREIGN KEY ("IdTerminal") REFERENCES dbo."Terminales"("IdTerminal") DEFERRABLE;


--
-- Name: Estacionamientos fk_057; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Estacionamientos"
    ADD CONSTRAINT fk_057 FOREIGN KEY ("IdAeropuerto") REFERENCES dbo."Aeropuertos"("IdAeropuerto") DEFERRABLE;


--
-- Name: Estacionamientos fk_058; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Estacionamientos"
    ADD CONSTRAINT fk_058 FOREIGN KEY ("IdTipoEstacionamiento") REFERENCES dbo."TiposDeEstacionamientos"("IdTipoEstacionamiento") DEFERRABLE;


--
-- Name: UsosDeEstacionamientos fk_059; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."UsosDeEstacionamientos"
    ADD CONSTRAINT fk_059 FOREIGN KEY ("IdPasajero") REFERENCES dbo."Pasajeros"("IdPasajero") DEFERRABLE;


--
-- Name: UsosDeEstacionamientos fk_060; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."UsosDeEstacionamientos"
    ADD CONSTRAINT fk_060 FOREIGN KEY ("IdEstacionamiento") REFERENCES dbo."Estacionamientos"("IdEstacionamiento") DEFERRABLE;


--
-- Name: UsosDeEstacionamientos fk_061; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."UsosDeEstacionamientos"
    ADD CONSTRAINT fk_061 FOREIGN KEY ("IdMoneda") REFERENCES dbo."Monedas"("IdMoneda") DEFERRABLE;


--
-- Name: AbonosDeEstacionamientos fk_062; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AbonosDeEstacionamientos"
    ADD CONSTRAINT fk_062 FOREIGN KEY ("IdPasajero") REFERENCES dbo."Pasajeros"("IdPasajero") DEFERRABLE;


--
-- Name: AbonosDeEstacionamientos fk_063; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AbonosDeEstacionamientos"
    ADD CONSTRAINT fk_063 FOREIGN KEY ("IdEstacionamiento") REFERENCES dbo."Estacionamientos"("IdEstacionamiento") DEFERRABLE;


--
-- Name: AbonosDeEstacionamientos fk_064; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AbonosDeEstacionamientos"
    ADD CONSTRAINT fk_064 FOREIGN KEY ("IdMoneda") REFERENCES dbo."Monedas"("IdMoneda") DEFERRABLE;


--
-- Name: TarifasDeEstacionamientos fk_065; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TarifasDeEstacionamientos"
    ADD CONSTRAINT fk_065 FOREIGN KEY ("IdEstacionamiento") REFERENCES dbo."Estacionamientos"("IdEstacionamiento") DEFERRABLE;


--
-- Name: TarifasDeEstacionamientos fk_066; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TarifasDeEstacionamientos"
    ADD CONSTRAINT fk_066 FOREIGN KEY ("IdMoneda") REFERENCES dbo."Monedas"("IdMoneda") DEFERRABLE;


--
-- Name: AccesosDeEstacionamientos fk_067; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AccesosDeEstacionamientos"
    ADD CONSTRAINT fk_067 FOREIGN KEY ("IdEstacionamiento") REFERENCES dbo."Estacionamientos"("IdEstacionamiento") DEFERRABLE;


--
-- Name: ConveniosDeEstacionamientos fk_068; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ConveniosDeEstacionamientos"
    ADD CONSTRAINT fk_068 FOREIGN KEY ("IdEstacionamiento") REFERENCES dbo."Estacionamientos"("IdEstacionamiento") DEFERRABLE;


--
-- Name: Transportes fk_069; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Transportes"
    ADD CONSTRAINT fk_069 FOREIGN KEY ("IdTipoTransporte") REFERENCES dbo."TiposDeTransportes"("IdTipoTransporte") DEFERRABLE;


--
-- Name: Transportes fk_070; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Transportes"
    ADD CONSTRAINT fk_070 FOREIGN KEY ("IdPaisRegistro") REFERENCES dbo."Paises"("IdPais") DEFERRABLE;


--
-- Name: Conductores fk_071; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Conductores"
    ADD CONSTRAINT fk_071 FOREIGN KEY ("IdTransporte") REFERENCES dbo."Transportes"("IdTransporte") DEFERRABLE;


--
-- Name: Conductores fk_072; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Conductores"
    ADD CONSTRAINT fk_072 FOREIGN KEY ("IdPaisEmisor") REFERENCES dbo."Paises"("IdPais") DEFERRABLE;


--
-- Name: RutasDeTransportes fk_073; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."RutasDeTransportes"
    ADD CONSTRAINT fk_073 FOREIGN KEY ("IdAeropuerto") REFERENCES dbo."Aeropuertos"("IdAeropuerto") DEFERRABLE;


--
-- Name: ParadasDeTransportes fk_074; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ParadasDeTransportes"
    ADD CONSTRAINT fk_074 FOREIGN KEY ("IdRutaTransporte") REFERENCES dbo."RutasDeTransportes"("IdRutaTransporte") DEFERRABLE;


--
-- Name: ParadasDeTransportes fk_075; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ParadasDeTransportes"
    ADD CONSTRAINT fk_075 FOREIGN KEY ("IdCiudad") REFERENCES dbo."Ciudades"("IdCiudad") DEFERRABLE;


--
-- Name: TarifasDeTransportes fk_076; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TarifasDeTransportes"
    ADD CONSTRAINT fk_076 FOREIGN KEY ("IdRutaTransporte") REFERENCES dbo."RutasDeTransportes"("IdRutaTransporte") DEFERRABLE;


--
-- Name: TarifasDeTransportes fk_077; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TarifasDeTransportes"
    ADD CONSTRAINT fk_077 FOREIGN KEY ("IdMoneda") REFERENCES dbo."Monedas"("IdMoneda") DEFERRABLE;


--
-- Name: ServiciosDeTransportes fk_078; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ServiciosDeTransportes"
    ADD CONSTRAINT fk_078 FOREIGN KEY ("IdTransporte") REFERENCES dbo."Transportes"("IdTransporte") DEFERRABLE;


--
-- Name: ServiciosDeTransportes fk_079; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ServiciosDeTransportes"
    ADD CONSTRAINT fk_079 FOREIGN KEY ("IdRutaTransporte") REFERENCES dbo."RutasDeTransportes"("IdRutaTransporte") DEFERRABLE;


--
-- Name: AutorizacionesDeTransportes fk_080; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AutorizacionesDeTransportes"
    ADD CONSTRAINT fk_080 FOREIGN KEY ("IdTransporte") REFERENCES dbo."Transportes"("IdTransporte") DEFERRABLE;


--
-- Name: AutorizacionesDeTransportes fk_081; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AutorizacionesDeTransportes"
    ADD CONSTRAINT fk_081 FOREIGN KEY ("IdAeropuerto") REFERENCES dbo."Aeropuertos"("IdAeropuerto") DEFERRABLE;


--
-- Name: Sucursales fk_082; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Sucursales"
    ADD CONSTRAINT fk_082 FOREIGN KEY ("IdAgenciaViaje") REFERENCES dbo."AgenciasDeViajes"("IdAgenciaViaje") DEFERRABLE;


--
-- Name: Sucursales fk_083; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Sucursales"
    ADD CONSTRAINT fk_083 FOREIGN KEY ("IdAeropuerto") REFERENCES dbo."Aeropuertos"("IdAeropuerto") DEFERRABLE;


--
-- Name: AgentesDeViajes fk_084; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AgentesDeViajes"
    ADD CONSTRAINT fk_084 FOREIGN KEY ("IdSucursal") REFERENCES dbo."Sucursales"("IdSucursal") DEFERRABLE;


--
-- Name: PaquetesDeViajes fk_085; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PaquetesDeViajes"
    ADD CONSTRAINT fk_085 FOREIGN KEY ("IdAgenciaViaje") REFERENCES dbo."AgenciasDeViajes"("IdAgenciaViaje") DEFERRABLE;


--
-- Name: PaquetesDeViajes fk_086; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PaquetesDeViajes"
    ADD CONSTRAINT fk_086 FOREIGN KEY ("IdMoneda") REFERENCES dbo."Monedas"("IdMoneda") DEFERRABLE;


--
-- Name: ReservasDeAgencias fk_087; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeAgencias"
    ADD CONSTRAINT fk_087 FOREIGN KEY ("IdPasajero") REFERENCES dbo."Pasajeros"("IdPasajero") DEFERRABLE;


--
-- Name: ReservasDeAgencias fk_088; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeAgencias"
    ADD CONSTRAINT fk_088 FOREIGN KEY ("IdAgenteViaje") REFERENCES dbo."AgentesDeViajes"("IdAgenteViaje") DEFERRABLE;


--
-- Name: ReservasDeAgencias fk_089; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeAgencias"
    ADD CONSTRAINT fk_089 FOREIGN KEY ("IdPaqueteViaje") REFERENCES dbo."PaquetesDeViajes"("IdPaqueteViaje") DEFERRABLE;


--
-- Name: ReservasDeAgencias fk_090; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeAgencias"
    ADD CONSTRAINT fk_090 FOREIGN KEY ("IdMoneda") REFERENCES dbo."Monedas"("IdMoneda") DEFERRABLE;


--
-- Name: DetallesDeReservas fk_091; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeReservas"
    ADD CONSTRAINT fk_091 FOREIGN KEY ("IdReservaAgencia") REFERENCES dbo."ReservasDeAgencias"("IdReservaAgencia") DEFERRABLE;


--
-- Name: DetallesDeReservas fk_092; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeReservas"
    ADD CONSTRAINT fk_092 FOREIGN KEY ("IdVuelo") REFERENCES dbo."Vuelos"("IdVuelo") DEFERRABLE;


--
-- Name: ConveniosDeAgenciasConAerolineas fk_093; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ConveniosDeAgenciasConAerolineas"
    ADD CONSTRAINT fk_093 FOREIGN KEY ("IdAgenciaViaje") REFERENCES dbo."AgenciasDeViajes"("IdAgenciaViaje") DEFERRABLE;


--
-- Name: ConveniosDeAgenciasConAerolineas fk_094; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ConveniosDeAgenciasConAerolineas"
    ADD CONSTRAINT fk_094 FOREIGN KEY ("IdAerolinea") REFERENCES dbo."Aerolineas"("IdAerolinea") DEFERRABLE;


--
-- Name: ComisionesDeAgencias fk_095; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ComisionesDeAgencias"
    ADD CONSTRAINT fk_095 FOREIGN KEY ("IdConvenioAgenciaAerolinea") REFERENCES dbo."ConveniosDeAgenciasConAerolineas"("IdConvenioAgenciaAerolinea") DEFERRABLE;


--
-- Name: ComisionesDeAgencias fk_096; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ComisionesDeAgencias"
    ADD CONSTRAINT fk_096 FOREIGN KEY ("IdVentaBoleto") REFERENCES dbo."VentasDeBoletos"("IdVentaBoleto") DEFERRABLE;


--
-- Name: ConveniosDeTransportes fk_097; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ConveniosDeTransportes"
    ADD CONSTRAINT fk_097 FOREIGN KEY ("IdTransporte") REFERENCES dbo."Transportes"("IdTransporte") DEFERRABLE;


--
-- Name: ConveniosDeTransportes fk_098; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ConveniosDeTransportes"
    ADD CONSTRAINT fk_098 FOREIGN KEY ("IdAgenciaViaje") REFERENCES dbo."AgenciasDeViajes"("IdAgenciaViaje") DEFERRABLE;


--
-- Name: ReservasDeTransportes fk_099; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeTransportes"
    ADD CONSTRAINT fk_099 FOREIGN KEY ("IdPasajero") REFERENCES dbo."Pasajeros"("IdPasajero") DEFERRABLE;


--
-- Name: ReservasDeTransportes fk_100; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeTransportes"
    ADD CONSTRAINT fk_100 FOREIGN KEY ("IdServicioTransporte") REFERENCES dbo."ServiciosDeTransportes"("IdServicioTransporte") DEFERRABLE;


--
-- Name: ReservasDeTransportes fk_101; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeTransportes"
    ADD CONSTRAINT fk_101 FOREIGN KEY ("IdTarifaTransporte") REFERENCES dbo."TarifasDeTransportes"("IdTarifaTransporte") DEFERRABLE;


--
-- Name: ReservasDeTransportes fk_102; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeTransportes"
    ADD CONSTRAINT fk_102 FOREIGN KEY ("IdReservaAgencia") REFERENCES dbo."ReservasDeAgencias"("IdReservaAgencia") DEFERRABLE;


--
-- Name: ReservasDeEstacionamientos fk_103; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeEstacionamientos"
    ADD CONSTRAINT fk_103 FOREIGN KEY ("IdPasajero") REFERENCES dbo."Pasajeros"("IdPasajero") DEFERRABLE;


--
-- Name: ReservasDeEstacionamientos fk_104; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeEstacionamientos"
    ADD CONSTRAINT fk_104 FOREIGN KEY ("IdTarifaEstacionamiento") REFERENCES dbo."TarifasDeEstacionamientos"("IdTarifaEstacionamiento") DEFERRABLE;


--
-- Name: ReservasDeEstacionamientos fk_105; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeEstacionamientos"
    ADD CONSTRAINT fk_105 FOREIGN KEY ("IdReservaAgencia") REFERENCES dbo."ReservasDeAgencias"("IdReservaAgencia") DEFERRABLE;


--
-- Name: Empleados fk_106; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Empleados"
    ADD CONSTRAINT fk_106 FOREIGN KEY ("IdAeropuerto") REFERENCES dbo."Aeropuertos"("IdAeropuerto") DEFERRABLE;


--
-- Name: Empleados fk_107; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Empleados"
    ADD CONSTRAINT fk_107 FOREIGN KEY ("IdHorario") REFERENCES dbo."Horarios"("IdHorario") DEFERRABLE;


--
-- Name: Puestos fk_108; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Puestos"
    ADD CONSTRAINT fk_108 FOREIGN KEY ("IdMoneda") REFERENCES dbo."Monedas"("IdMoneda") DEFERRABLE;


--
-- Name: DepartamentosPuestos fk_109; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DepartamentosPuestos"
    ADD CONSTRAINT fk_109 FOREIGN KEY ("IdDepartamento") REFERENCES dbo."Departamentos"("IdDepartamento") DEFERRABLE;


--
-- Name: DepartamentosPuestos fk_110; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DepartamentosPuestos"
    ADD CONSTRAINT fk_110 FOREIGN KEY ("IdPuesto") REFERENCES dbo."Puestos"("IdPuesto") DEFERRABLE;


--
-- Name: EmpleadosPuestos fk_111; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."EmpleadosPuestos"
    ADD CONSTRAINT fk_111 FOREIGN KEY ("IdEmpleado") REFERENCES dbo."Empleados"("IdEmpleado") DEFERRABLE;


--
-- Name: EmpleadosPuestos fk_112; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."EmpleadosPuestos"
    ADD CONSTRAINT fk_112 FOREIGN KEY ("IdPuesto") REFERENCES dbo."Puestos"("IdPuesto") DEFERRABLE;


--
-- Name: CredencialesDeEmpleados fk_113; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CredencialesDeEmpleados"
    ADD CONSTRAINT fk_113 FOREIGN KEY ("IdEmpleado") REFERENCES dbo."Empleados"("IdEmpleado") DEFERRABLE;


--
-- Name: RegistrosDeAccesos fk_114; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."RegistrosDeAccesos"
    ADD CONSTRAINT fk_114 FOREIGN KEY ("IdCredencialEmpleado") REFERENCES dbo."CredencialesDeEmpleados"("IdCredencialEmpleado") DEFERRABLE;


--
-- Name: RegistrosDeAccesos fk_115; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."RegistrosDeAccesos"
    ADD CONSTRAINT fk_115 FOREIGN KEY ("IdZonaRestringida") REFERENCES dbo."ZonasRestringidas"("IdZonaRestringida") DEFERRABLE;


--
-- Name: Tripulaciones fk_116; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Tripulaciones"
    ADD CONSTRAINT fk_116 FOREIGN KEY ("IdEmpleado") REFERENCES dbo."Empleados"("IdEmpleado") DEFERRABLE;


--
-- Name: Tripulaciones fk_117; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Tripulaciones"
    ADD CONSTRAINT fk_117 FOREIGN KEY ("IdVuelo") REFERENCES dbo."Vuelos"("IdVuelo") DEFERRABLE;


--
-- Name: Tiendas fk_118; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Tiendas"
    ADD CONSTRAINT fk_118 FOREIGN KEY ("IdAeropuerto") REFERENCES dbo."Aeropuertos"("IdAeropuerto") DEFERRABLE;


--
-- Name: Tiendas fk_119; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Tiendas"
    ADD CONSTRAINT fk_119 FOREIGN KEY ("IdTipoTienda") REFERENCES dbo."TiposDeTiendas"("IdTipoTienda") DEFERRABLE;


--
-- Name: Tiendas fk_120; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Tiendas"
    ADD CONSTRAINT fk_120 FOREIGN KEY ("IdEmpleadoResponsable") REFERENCES dbo."Empleados"("IdEmpleado") DEFERRABLE;


--
-- Name: Clientes fk_121; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Clientes"
    ADD CONSTRAINT fk_121 FOREIGN KEY ("IdTipoCliente") REFERENCES dbo."TiposDeClientes"("IdTipoCliente") DEFERRABLE;


--
-- Name: Clientes fk_122; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Clientes"
    ADD CONSTRAINT fk_122 FOREIGN KEY ("IdDatosFiscales") REFERENCES dbo."DatosFiscales"("IdDatosFiscales") DEFERRABLE;


--
-- Name: Productos fk_123; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Productos"
    ADD CONSTRAINT fk_123 FOREIGN KEY ("IdTipoProducto") REFERENCES dbo."TiposDeProductos"("IdTipoProducto") DEFERRABLE;


--
-- Name: Productos fk_124; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Productos"
    ADD CONSTRAINT fk_124 FOREIGN KEY ("IdMoneda") REFERENCES dbo."Monedas"("IdMoneda") DEFERRABLE;


--
-- Name: Proveedores fk_125; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Proveedores"
    ADD CONSTRAINT fk_125 FOREIGN KEY ("IdTipoProveedor") REFERENCES dbo."TiposDeProveedores"("IdTipoProveedor") DEFERRABLE;


--
-- Name: ComprasDeProductos fk_126; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ComprasDeProductos"
    ADD CONSTRAINT fk_126 FOREIGN KEY ("IdProveedor") REFERENCES dbo."Proveedores"("IdProveedor") DEFERRABLE;


--
-- Name: ComprasDeProductos fk_127; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ComprasDeProductos"
    ADD CONSTRAINT fk_127 FOREIGN KEY ("IdMoneda") REFERENCES dbo."Monedas"("IdMoneda") DEFERRABLE;


--
-- Name: DetallesDePedidos fk_128; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDePedidos"
    ADD CONSTRAINT fk_128 FOREIGN KEY ("IdTienda") REFERENCES dbo."Tiendas"("IdTienda") DEFERRABLE;


--
-- Name: DetallesDePedidos fk_129; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDePedidos"
    ADD CONSTRAINT fk_129 FOREIGN KEY ("IdCompraProducto") REFERENCES dbo."ComprasDeProductos"("IdCompraProducto") DEFERRABLE;


--
-- Name: DetallesDeComprasDeProductos fk_130; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeComprasDeProductos"
    ADD CONSTRAINT fk_130 FOREIGN KEY ("IdCompraProducto") REFERENCES dbo."ComprasDeProductos"("IdCompraProducto") DEFERRABLE;


--
-- Name: DetallesDeComprasDeProductos fk_131; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeComprasDeProductos"
    ADD CONSTRAINT fk_131 FOREIGN KEY ("IdProducto") REFERENCES dbo."Productos"("IdProducto") DEFERRABLE;


--
-- Name: VentasDeProductos fk_132; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."VentasDeProductos"
    ADD CONSTRAINT fk_132 FOREIGN KEY ("IdVenta") REFERENCES dbo."Ventas"("IdVenta") DEFERRABLE;


--
-- Name: DetallesDeVentasDeProductos fk_133; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeVentasDeProductos"
    ADD CONSTRAINT fk_133 FOREIGN KEY ("IdVentaProducto") REFERENCES dbo."VentasDeProductos"("IdVentaProducto") DEFERRABLE;


--
-- Name: DetallesDeVentasDeProductos fk_134; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeVentasDeProductos"
    ADD CONSTRAINT fk_134 FOREIGN KEY ("IdProducto") REFERENCES dbo."Productos"("IdProducto") DEFERRABLE;


--
-- Name: DetallesDeFacturas fk_135; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeFacturas"
    ADD CONSTRAINT fk_135 FOREIGN KEY ("IdFactura") REFERENCES dbo."Facturas"("IdFactura") DEFERRABLE;


--
-- Name: NotasDeCreditos fk_136; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."NotasDeCreditos"
    ADD CONSTRAINT fk_136 FOREIGN KEY ("IdFactura") REFERENCES dbo."Facturas"("IdFactura") DEFERRABLE;


--
-- Name: DetallesDeNotasDeCreditos fk_137; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeNotasDeCreditos"
    ADD CONSTRAINT fk_137 FOREIGN KEY ("IdNotaCredito") REFERENCES dbo."NotasDeCreditos"("IdNotaCredito") DEFERRABLE;


--
-- Name: DetallesDeNotasDeCreditos fk_138; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeNotasDeCreditos"
    ADD CONSTRAINT fk_138 FOREIGN KEY ("IdDetalleFactura") REFERENCES dbo."DetallesDeFacturas"("IdDetalleFactura") DEFERRABLE;


--
-- Name: ImpuestosDeDetallesDeFacturas fk_139; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ImpuestosDeDetallesDeFacturas"
    ADD CONSTRAINT fk_139 FOREIGN KEY ("IdDetalleFactura") REFERENCES dbo."DetallesDeFacturas"("IdDetalleFactura") DEFERRABLE;


--
-- Name: ImpuestosDeDetallesDeFacturas fk_140; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ImpuestosDeDetallesDeFacturas"
    ADD CONSTRAINT fk_140 FOREIGN KEY ("IdImpuesto") REFERENCES dbo."Impuestos"("IdImpuesto") DEFERRABLE;


--
-- Name: ContratosDeTelecomunicaciones fk_141; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ContratosDeTelecomunicaciones"
    ADD CONSTRAINT fk_141 FOREIGN KEY ("IdAeropuerto") REFERENCES dbo."Aeropuertos"("IdAeropuerto") DEFERRABLE;


--
-- Name: ContratosDeTelecomunicaciones fk_142; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ContratosDeTelecomunicaciones"
    ADD CONSTRAINT fk_142 FOREIGN KEY ("IdProveedor") REFERENCES dbo."Proveedores"("IdProveedor") DEFERRABLE;


--
-- Name: ContratosDeTelecomunicaciones fk_143; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ContratosDeTelecomunicaciones"
    ADD CONSTRAINT fk_143 FOREIGN KEY ("IdMoneda") REFERENCES dbo."Monedas"("IdMoneda") DEFERRABLE;


--
-- Name: LineasTelefonicas fk_144; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."LineasTelefonicas"
    ADD CONSTRAINT fk_144 FOREIGN KEY ("IdContratoTelecomunicaciones") REFERENCES dbo."ContratosDeTelecomunicaciones"("IdContratoTelecomunicaciones") DEFERRABLE;


--
-- Name: Telefonos fk_145; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Telefonos"
    ADD CONSTRAINT fk_145 FOREIGN KEY ("IdLineaTelefonica") REFERENCES dbo."LineasTelefonicas"("IdLineaTelefonica") DEFERRABLE;


--
-- Name: Telefonos fk_146; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Telefonos"
    ADD CONSTRAINT fk_146 FOREIGN KEY ("IdTerminal") REFERENCES dbo."Terminales"("IdTerminal") DEFERRABLE;


--
-- Name: Telefonos fk_147; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Telefonos"
    ADD CONSTRAINT fk_147 FOREIGN KEY ("IdDepartamento") REFERENCES dbo."Departamentos"("IdDepartamento") DEFERRABLE;


--
-- Name: Llamadas fk_148; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Llamadas"
    ADD CONSTRAINT fk_148 FOREIGN KEY ("IdTelefono") REFERENCES dbo."Telefonos"("IdTelefono") DEFERRABLE;


--
-- Name: RedesDeInternet fk_149; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."RedesDeInternet"
    ADD CONSTRAINT fk_149 FOREIGN KEY ("IdContratoTelecomunicaciones") REFERENCES dbo."ContratosDeTelecomunicaciones"("IdContratoTelecomunicaciones") DEFERRABLE;


--
-- Name: PuntosDeAcceso fk_150; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PuntosDeAcceso"
    ADD CONSTRAINT fk_150 FOREIGN KEY ("IdRedInternet") REFERENCES dbo."RedesDeInternet"("IdRedInternet") DEFERRABLE;


--
-- Name: PuntosDeAcceso fk_151; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PuntosDeAcceso"
    ADD CONSTRAINT fk_151 FOREIGN KEY ("IdTerminal") REFERENCES dbo."Terminales"("IdTerminal") DEFERRABLE;


--
-- Name: PoliticasDeAccesos fk_152; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PoliticasDeAccesos"
    ADD CONSTRAINT fk_152 FOREIGN KEY ("IdRedInternet") REFERENCES dbo."RedesDeInternet"("IdRedInternet") DEFERRABLE;


--
-- Name: SesionesDeInternet fk_153; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."SesionesDeInternet"
    ADD CONSTRAINT fk_153 FOREIGN KEY ("IdCliente") REFERENCES dbo."Clientes"("IdCliente") DEFERRABLE;


--
-- Name: SesionesDeInternet fk_154; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."SesionesDeInternet"
    ADD CONSTRAINT fk_154 FOREIGN KEY ("IdPuntoAcceso") REFERENCES dbo."PuntosDeAcceso"("IdPuntoAcceso") DEFERRABLE;


--
-- Name: SesionesDeInternet fk_155; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."SesionesDeInternet"
    ADD CONSTRAINT fk_155 FOREIGN KEY ("IdPoliticaAcceso") REFERENCES dbo."PoliticasDeAccesos"("IdPoliticaAcceso") DEFERRABLE;


--
-- Name: DetallesDeCambios fk_156; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeCambios"
    ADD CONSTRAINT fk_156 FOREIGN KEY ("IdCambio") REFERENCES dbo."BitacorasDeCambios"("IdCambio") DEFERRABLE;


--
-- Name: Ventas fk_157; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Ventas"
    ADD CONSTRAINT fk_157 FOREIGN KEY ("IdCliente") REFERENCES dbo."Clientes"("IdCliente") DEFERRABLE;


--
-- Name: HorariosDias fk_158; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."HorariosDias"
    ADD CONSTRAINT fk_158 FOREIGN KEY ("IdHorario") REFERENCES dbo."Horarios"("IdHorario") DEFERRABLE;


--
-- Name: HorariosDias fk_159; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."HorariosDias"
    ADD CONSTRAINT fk_159 FOREIGN KEY ("IdDiaSemana") REFERENCES dbo."DiasDeSemanas"("IdDiaSemana") DEFERRABLE;


--
-- Name: CodigosPostales fk_160; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CodigosPostales"
    ADD CONSTRAINT fk_160 FOREIGN KEY ("IdCiudad") REFERENCES dbo."Ciudades"("IdCiudad") DEFERRABLE;


--
-- Name: IdentificacionesDePasajeros fk_161; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."IdentificacionesDePasajeros"
    ADD CONSTRAINT fk_161 FOREIGN KEY ("IdPasajero") REFERENCES dbo."Pasajeros"("IdPasajero") DEFERRABLE;


--
-- Name: IdentificacionesDePasajeros fk_162; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."IdentificacionesDePasajeros"
    ADD CONSTRAINT fk_162 FOREIGN KEY ("IdTipoIdentificacion") REFERENCES dbo."TiposDeIdentificaciones"("IdTipoIdentificacion") DEFERRABLE;


--
-- Name: IdentificacionesDePasajeros fk_163; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."IdentificacionesDePasajeros"
    ADD CONSTRAINT fk_163 FOREIGN KEY ("IdPaisEmisor") REFERENCES dbo."Paises"("IdPais") DEFERRABLE;


--
-- Name: Usuarios fk_164; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Usuarios"
    ADD CONSTRAINT fk_164 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Usuarios fk_165; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Usuarios"
    ADD CONSTRAINT fk_165 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Roles fk_166; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Roles"
    ADD CONSTRAINT fk_166 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Roles fk_167; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Roles"
    ADD CONSTRAINT fk_167 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Roles fk_168; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Roles"
    ADD CONSTRAINT fk_168 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Permisos fk_169; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Permisos"
    ADD CONSTRAINT fk_169 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Permisos fk_170; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Permisos"
    ADD CONSTRAINT fk_170 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Permisos fk_171; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Permisos"
    ADD CONSTRAINT fk_171 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: BitacorasDeCambios fk_172; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."BitacorasDeCambios"
    ADD CONSTRAINT fk_172 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: BitacorasDeCambios fk_173; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."BitacorasDeCambios"
    ADD CONSTRAINT fk_173 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: BitacorasDeCambios fk_174; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."BitacorasDeCambios"
    ADD CONSTRAINT fk_174 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Paises fk_175; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Paises"
    ADD CONSTRAINT fk_175 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Paises fk_176; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Paises"
    ADD CONSTRAINT fk_176 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Paises fk_177; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Paises"
    ADD CONSTRAINT fk_177 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Estados fk_178; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Estados"
    ADD CONSTRAINT fk_178 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Estados fk_179; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Estados"
    ADD CONSTRAINT fk_179 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Estados fk_180; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Estados"
    ADD CONSTRAINT fk_180 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Ciudades fk_181; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Ciudades"
    ADD CONSTRAINT fk_181 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Ciudades fk_182; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Ciudades"
    ADD CONSTRAINT fk_182 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Ciudades fk_183; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Ciudades"
    ADD CONSTRAINT fk_183 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Aeropuertos fk_184; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aeropuertos"
    ADD CONSTRAINT fk_184 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Aeropuertos fk_185; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aeropuertos"
    ADD CONSTRAINT fk_185 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Aeropuertos fk_186; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aeropuertos"
    ADD CONSTRAINT fk_186 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Terminales fk_187; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Terminales"
    ADD CONSTRAINT fk_187 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Terminales fk_188; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Terminales"
    ADD CONSTRAINT fk_188 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Terminales fk_189; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Terminales"
    ADD CONSTRAINT fk_189 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Salas fk_190; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Salas"
    ADD CONSTRAINT fk_190 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Salas fk_191; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Salas"
    ADD CONSTRAINT fk_191 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Salas fk_192; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Salas"
    ADD CONSTRAINT fk_192 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Puertas fk_193; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Puertas"
    ADD CONSTRAINT fk_193 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Puertas fk_194; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Puertas"
    ADD CONSTRAINT fk_194 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Puertas fk_195; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Puertas"
    ADD CONSTRAINT fk_195 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Pistas fk_196; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Pistas"
    ADD CONSTRAINT fk_196 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Pistas fk_197; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Pistas"
    ADD CONSTRAINT fk_197 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Pistas fk_198; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Pistas"
    ADD CONSTRAINT fk_198 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ZonasRestringidas fk_199; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ZonasRestringidas"
    ADD CONSTRAINT fk_199 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ZonasRestringidas fk_200; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ZonasRestringidas"
    ADD CONSTRAINT fk_200 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ZonasRestringidas fk_201; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ZonasRestringidas"
    ADD CONSTRAINT fk_201 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeAsientos fk_202; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeAsientos"
    ADD CONSTRAINT fk_202 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeAsientos fk_203; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeAsientos"
    ADD CONSTRAINT fk_203 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeAsientos fk_204; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeAsientos"
    ADD CONSTRAINT fk_204 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ClasesDeVuelos fk_205; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ClasesDeVuelos"
    ADD CONSTRAINT fk_205 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ClasesDeVuelos fk_206; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ClasesDeVuelos"
    ADD CONSTRAINT fk_206 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ClasesDeVuelos fk_207; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ClasesDeVuelos"
    ADD CONSTRAINT fk_207 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeEquipajes fk_208; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeEquipajes"
    ADD CONSTRAINT fk_208 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeEquipajes fk_209; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeEquipajes"
    ADD CONSTRAINT fk_209 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeEquipajes fk_210; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeEquipajes"
    ADD CONSTRAINT fk_210 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeDocumentaciones fk_211; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeDocumentaciones"
    ADD CONSTRAINT fk_211 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeDocumentaciones fk_212; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeDocumentaciones"
    ADD CONSTRAINT fk_212 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeDocumentaciones fk_213; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeDocumentaciones"
    ADD CONSTRAINT fk_213 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeCheckIns fk_214; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeCheckIns"
    ADD CONSTRAINT fk_214 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeCheckIns fk_215; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeCheckIns"
    ADD CONSTRAINT fk_215 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeCheckIns fk_216; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeCheckIns"
    ADD CONSTRAINT fk_216 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDePagos fk_217; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDePagos"
    ADD CONSTRAINT fk_217 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDePagos fk_218; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDePagos"
    ADD CONSTRAINT fk_218 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDePagos fk_219; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDePagos"
    ADD CONSTRAINT fk_219 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeAseguradoras fk_220; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeAseguradoras"
    ADD CONSTRAINT fk_220 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeAseguradoras fk_221; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeAseguradoras"
    ADD CONSTRAINT fk_221 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeAseguradoras fk_222; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeAseguradoras"
    ADD CONSTRAINT fk_222 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeEstacionamientos fk_223; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeEstacionamientos"
    ADD CONSTRAINT fk_223 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeEstacionamientos fk_224; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeEstacionamientos"
    ADD CONSTRAINT fk_224 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeEstacionamientos fk_225; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeEstacionamientos"
    ADD CONSTRAINT fk_225 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeTransportes fk_226; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeTransportes"
    ADD CONSTRAINT fk_226 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeTransportes fk_227; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeTransportes"
    ADD CONSTRAINT fk_227 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeTransportes fk_228; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeTransportes"
    ADD CONSTRAINT fk_228 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeTiendas fk_229; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeTiendas"
    ADD CONSTRAINT fk_229 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeTiendas fk_230; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeTiendas"
    ADD CONSTRAINT fk_230 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeTiendas fk_231; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeTiendas"
    ADD CONSTRAINT fk_231 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeClientes fk_232; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeClientes"
    ADD CONSTRAINT fk_232 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeClientes fk_233; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeClientes"
    ADD CONSTRAINT fk_233 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeClientes fk_234; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeClientes"
    ADD CONSTRAINT fk_234 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeProductos fk_235; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeProductos"
    ADD CONSTRAINT fk_235 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeProductos fk_236; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeProductos"
    ADD CONSTRAINT fk_236 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeProductos fk_237; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeProductos"
    ADD CONSTRAINT fk_237 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeProveedores fk_238; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeProveedores"
    ADD CONSTRAINT fk_238 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeProveedores fk_239; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeProveedores"
    ADD CONSTRAINT fk_239 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeProveedores fk_240; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeProveedores"
    ADD CONSTRAINT fk_240 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Aerolineas fk_241; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aerolineas"
    ADD CONSTRAINT fk_241 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Aerolineas fk_242; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aerolineas"
    ADD CONSTRAINT fk_242 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Aerolineas fk_243; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aerolineas"
    ADD CONSTRAINT fk_243 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: OperacionesDeAerolineasEnTerminales fk_244; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."OperacionesDeAerolineasEnTerminales"
    ADD CONSTRAINT fk_244 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: OperacionesDeAerolineasEnTerminales fk_245; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."OperacionesDeAerolineasEnTerminales"
    ADD CONSTRAINT fk_245 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: OperacionesDeAerolineasEnTerminales fk_246; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."OperacionesDeAerolineasEnTerminales"
    ADD CONSTRAINT fk_246 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Aviones fk_247; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aviones"
    ADD CONSTRAINT fk_247 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Aviones fk_248; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aviones"
    ADD CONSTRAINT fk_248 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Aviones fk_249; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aviones"
    ADD CONSTRAINT fk_249 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Asientos fk_250; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Asientos"
    ADD CONSTRAINT fk_250 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Asientos fk_251; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Asientos"
    ADD CONSTRAINT fk_251 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Asientos fk_252; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Asientos"
    ADD CONSTRAINT fk_252 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Vuelos fk_253; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Vuelos"
    ADD CONSTRAINT fk_253 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Vuelos fk_254; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Vuelos"
    ADD CONSTRAINT fk_254 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Vuelos fk_255; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Vuelos"
    ADD CONSTRAINT fk_255 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Escalas fk_256; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Escalas"
    ADD CONSTRAINT fk_256 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Escalas fk_257; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Escalas"
    ADD CONSTRAINT fk_257 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Escalas fk_258; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Escalas"
    ADD CONSTRAINT fk_258 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TarifasDeVuelos fk_259; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TarifasDeVuelos"
    ADD CONSTRAINT fk_259 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TarifasDeVuelos fk_260; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TarifasDeVuelos"
    ADD CONSTRAINT fk_260 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TarifasDeVuelos fk_261; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TarifasDeVuelos"
    ADD CONSTRAINT fk_261 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: AsignacionesDePuertas fk_262; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AsignacionesDePuertas"
    ADD CONSTRAINT fk_262 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: AsignacionesDePuertas fk_263; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AsignacionesDePuertas"
    ADD CONSTRAINT fk_263 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: AsignacionesDePuertas fk_264; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AsignacionesDePuertas"
    ADD CONSTRAINT fk_264 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DatosFiscales fk_265; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DatosFiscales"
    ADD CONSTRAINT fk_265 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DatosFiscales fk_266; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DatosFiscales"
    ADD CONSTRAINT fk_266 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DatosFiscales fk_267; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DatosFiscales"
    ADD CONSTRAINT fk_267 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Pasajeros fk_268; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Pasajeros"
    ADD CONSTRAINT fk_268 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Pasajeros fk_269; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Pasajeros"
    ADD CONSTRAINT fk_269 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Pasajeros fk_270; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Pasajeros"
    ADD CONSTRAINT fk_270 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: MotivosDeViajes fk_271; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."MotivosDeViajes"
    ADD CONSTRAINT fk_271 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: MotivosDeViajes fk_272; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."MotivosDeViajes"
    ADD CONSTRAINT fk_272 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: MotivosDeViajes fk_273; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."MotivosDeViajes"
    ADD CONSTRAINT fk_273 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Equipajes fk_274; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Equipajes"
    ADD CONSTRAINT fk_274 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Equipajes fk_275; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Equipajes"
    ADD CONSTRAINT fk_275 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Equipajes fk_276; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Equipajes"
    ADD CONSTRAINT fk_276 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Documentaciones fk_277; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Documentaciones"
    ADD CONSTRAINT fk_277 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Documentaciones fk_278; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Documentaciones"
    ADD CONSTRAINT fk_278 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Documentaciones fk_279; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Documentaciones"
    ADD CONSTRAINT fk_279 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Boletos fk_280; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Boletos"
    ADD CONSTRAINT fk_280 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Boletos fk_281; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Boletos"
    ADD CONSTRAINT fk_281 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Boletos fk_282; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Boletos"
    ADD CONSTRAINT fk_282 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: CheckIns fk_283; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CheckIns"
    ADD CONSTRAINT fk_283 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: CheckIns fk_284; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CheckIns"
    ADD CONSTRAINT fk_284 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: CheckIns fk_285; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CheckIns"
    ADD CONSTRAINT fk_285 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: FiltrosDeSeguridad fk_286; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."FiltrosDeSeguridad"
    ADD CONSTRAINT fk_286 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: FiltrosDeSeguridad fk_287; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."FiltrosDeSeguridad"
    ADD CONSTRAINT fk_287 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: FiltrosDeSeguridad fk_288; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."FiltrosDeSeguridad"
    ADD CONSTRAINT fk_288 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Migraciones fk_289; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Migraciones"
    ADD CONSTRAINT fk_289 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Migraciones fk_290; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Migraciones"
    ADD CONSTRAINT fk_290 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Migraciones fk_291; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Migraciones"
    ADD CONSTRAINT fk_291 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Aseguradoras fk_292; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aseguradoras"
    ADD CONSTRAINT fk_292 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Aseguradoras fk_293; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aseguradoras"
    ADD CONSTRAINT fk_293 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Aseguradoras fk_294; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aseguradoras"
    ADD CONSTRAINT fk_294 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: PolizasDeSeguros fk_295; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PolizasDeSeguros"
    ADD CONSTRAINT fk_295 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: PolizasDeSeguros fk_296; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PolizasDeSeguros"
    ADD CONSTRAINT fk_296 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: PolizasDeSeguros fk_297; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PolizasDeSeguros"
    ADD CONSTRAINT fk_297 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Pagos fk_298; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Pagos"
    ADD CONSTRAINT fk_298 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Pagos fk_299; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Pagos"
    ADD CONSTRAINT fk_299 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Pagos fk_300; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Pagos"
    ADD CONSTRAINT fk_300 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Facturas fk_301; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Facturas"
    ADD CONSTRAINT fk_301 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Facturas fk_302; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Facturas"
    ADD CONSTRAINT fk_302 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Facturas fk_303; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Facturas"
    ADD CONSTRAINT fk_303 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: VentasDeBoletos fk_304; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."VentasDeBoletos"
    ADD CONSTRAINT fk_304 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: VentasDeBoletos fk_305; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."VentasDeBoletos"
    ADD CONSTRAINT fk_305 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: VentasDeBoletos fk_306; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."VentasDeBoletos"
    ADD CONSTRAINT fk_306 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Aduanas fk_307; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aduanas"
    ADD CONSTRAINT fk_307 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Aduanas fk_308; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aduanas"
    ADD CONSTRAINT fk_308 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Aduanas fk_309; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Aduanas"
    ADD CONSTRAINT fk_309 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Estacionamientos fk_310; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Estacionamientos"
    ADD CONSTRAINT fk_310 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Estacionamientos fk_311; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Estacionamientos"
    ADD CONSTRAINT fk_311 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Estacionamientos fk_312; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Estacionamientos"
    ADD CONSTRAINT fk_312 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: UsosDeEstacionamientos fk_313; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."UsosDeEstacionamientos"
    ADD CONSTRAINT fk_313 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: UsosDeEstacionamientos fk_314; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."UsosDeEstacionamientos"
    ADD CONSTRAINT fk_314 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: UsosDeEstacionamientos fk_315; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."UsosDeEstacionamientos"
    ADD CONSTRAINT fk_315 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: AbonosDeEstacionamientos fk_316; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AbonosDeEstacionamientos"
    ADD CONSTRAINT fk_316 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: AbonosDeEstacionamientos fk_317; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AbonosDeEstacionamientos"
    ADD CONSTRAINT fk_317 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: AbonosDeEstacionamientos fk_318; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AbonosDeEstacionamientos"
    ADD CONSTRAINT fk_318 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TarifasDeEstacionamientos fk_319; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TarifasDeEstacionamientos"
    ADD CONSTRAINT fk_319 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TarifasDeEstacionamientos fk_320; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TarifasDeEstacionamientos"
    ADD CONSTRAINT fk_320 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TarifasDeEstacionamientos fk_321; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TarifasDeEstacionamientos"
    ADD CONSTRAINT fk_321 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: AccesosDeEstacionamientos fk_322; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AccesosDeEstacionamientos"
    ADD CONSTRAINT fk_322 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: AccesosDeEstacionamientos fk_323; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AccesosDeEstacionamientos"
    ADD CONSTRAINT fk_323 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: AccesosDeEstacionamientos fk_324; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AccesosDeEstacionamientos"
    ADD CONSTRAINT fk_324 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ConveniosDeEstacionamientos fk_325; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ConveniosDeEstacionamientos"
    ADD CONSTRAINT fk_325 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ConveniosDeEstacionamientos fk_326; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ConveniosDeEstacionamientos"
    ADD CONSTRAINT fk_326 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ConveniosDeEstacionamientos fk_327; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ConveniosDeEstacionamientos"
    ADD CONSTRAINT fk_327 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Transportes fk_328; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Transportes"
    ADD CONSTRAINT fk_328 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Transportes fk_329; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Transportes"
    ADD CONSTRAINT fk_329 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Transportes fk_330; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Transportes"
    ADD CONSTRAINT fk_330 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Conductores fk_331; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Conductores"
    ADD CONSTRAINT fk_331 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Conductores fk_332; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Conductores"
    ADD CONSTRAINT fk_332 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Conductores fk_333; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Conductores"
    ADD CONSTRAINT fk_333 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: RutasDeTransportes fk_334; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."RutasDeTransportes"
    ADD CONSTRAINT fk_334 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: RutasDeTransportes fk_335; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."RutasDeTransportes"
    ADD CONSTRAINT fk_335 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: RutasDeTransportes fk_336; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."RutasDeTransportes"
    ADD CONSTRAINT fk_336 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ParadasDeTransportes fk_337; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ParadasDeTransportes"
    ADD CONSTRAINT fk_337 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ParadasDeTransportes fk_338; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ParadasDeTransportes"
    ADD CONSTRAINT fk_338 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ParadasDeTransportes fk_339; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ParadasDeTransportes"
    ADD CONSTRAINT fk_339 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TarifasDeTransportes fk_340; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TarifasDeTransportes"
    ADD CONSTRAINT fk_340 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TarifasDeTransportes fk_341; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TarifasDeTransportes"
    ADD CONSTRAINT fk_341 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TarifasDeTransportes fk_342; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TarifasDeTransportes"
    ADD CONSTRAINT fk_342 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ServiciosDeTransportes fk_343; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ServiciosDeTransportes"
    ADD CONSTRAINT fk_343 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ServiciosDeTransportes fk_344; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ServiciosDeTransportes"
    ADD CONSTRAINT fk_344 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ServiciosDeTransportes fk_345; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ServiciosDeTransportes"
    ADD CONSTRAINT fk_345 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: AutorizacionesDeTransportes fk_346; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AutorizacionesDeTransportes"
    ADD CONSTRAINT fk_346 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: AutorizacionesDeTransportes fk_347; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AutorizacionesDeTransportes"
    ADD CONSTRAINT fk_347 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: AutorizacionesDeTransportes fk_348; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AutorizacionesDeTransportes"
    ADD CONSTRAINT fk_348 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: AgenciasDeViajes fk_349; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AgenciasDeViajes"
    ADD CONSTRAINT fk_349 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: AgenciasDeViajes fk_350; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AgenciasDeViajes"
    ADD CONSTRAINT fk_350 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: AgenciasDeViajes fk_351; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AgenciasDeViajes"
    ADD CONSTRAINT fk_351 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Sucursales fk_352; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Sucursales"
    ADD CONSTRAINT fk_352 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Sucursales fk_353; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Sucursales"
    ADD CONSTRAINT fk_353 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Sucursales fk_354; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Sucursales"
    ADD CONSTRAINT fk_354 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: AgentesDeViajes fk_355; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AgentesDeViajes"
    ADD CONSTRAINT fk_355 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: AgentesDeViajes fk_356; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AgentesDeViajes"
    ADD CONSTRAINT fk_356 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: AgentesDeViajes fk_357; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."AgentesDeViajes"
    ADD CONSTRAINT fk_357 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: PaquetesDeViajes fk_358; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PaquetesDeViajes"
    ADD CONSTRAINT fk_358 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: PaquetesDeViajes fk_359; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PaquetesDeViajes"
    ADD CONSTRAINT fk_359 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: PaquetesDeViajes fk_360; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PaquetesDeViajes"
    ADD CONSTRAINT fk_360 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ReservasDeAgencias fk_361; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeAgencias"
    ADD CONSTRAINT fk_361 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ReservasDeAgencias fk_362; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeAgencias"
    ADD CONSTRAINT fk_362 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ReservasDeAgencias fk_363; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeAgencias"
    ADD CONSTRAINT fk_363 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDeReservas fk_364; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeReservas"
    ADD CONSTRAINT fk_364 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDeReservas fk_365; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeReservas"
    ADD CONSTRAINT fk_365 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDeReservas fk_366; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeReservas"
    ADD CONSTRAINT fk_366 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ConveniosDeAgenciasConAerolineas fk_367; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ConveniosDeAgenciasConAerolineas"
    ADD CONSTRAINT fk_367 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ConveniosDeAgenciasConAerolineas fk_368; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ConveniosDeAgenciasConAerolineas"
    ADD CONSTRAINT fk_368 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ConveniosDeAgenciasConAerolineas fk_369; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ConveniosDeAgenciasConAerolineas"
    ADD CONSTRAINT fk_369 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ComisionesDeAgencias fk_370; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ComisionesDeAgencias"
    ADD CONSTRAINT fk_370 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ComisionesDeAgencias fk_371; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ComisionesDeAgencias"
    ADD CONSTRAINT fk_371 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ComisionesDeAgencias fk_372; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ComisionesDeAgencias"
    ADD CONSTRAINT fk_372 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ConveniosDeTransportes fk_373; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ConveniosDeTransportes"
    ADD CONSTRAINT fk_373 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ConveniosDeTransportes fk_374; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ConveniosDeTransportes"
    ADD CONSTRAINT fk_374 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ConveniosDeTransportes fk_375; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ConveniosDeTransportes"
    ADD CONSTRAINT fk_375 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ReservasDeTransportes fk_376; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeTransportes"
    ADD CONSTRAINT fk_376 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ReservasDeTransportes fk_377; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeTransportes"
    ADD CONSTRAINT fk_377 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ReservasDeTransportes fk_378; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeTransportes"
    ADD CONSTRAINT fk_378 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ReservasDeEstacionamientos fk_379; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeEstacionamientos"
    ADD CONSTRAINT fk_379 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ReservasDeEstacionamientos fk_380; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeEstacionamientos"
    ADD CONSTRAINT fk_380 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ReservasDeEstacionamientos fk_381; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ReservasDeEstacionamientos"
    ADD CONSTRAINT fk_381 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Horarios fk_382; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Horarios"
    ADD CONSTRAINT fk_382 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Horarios fk_383; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Horarios"
    ADD CONSTRAINT fk_383 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Horarios fk_384; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Horarios"
    ADD CONSTRAINT fk_384 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Empleados fk_385; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Empleados"
    ADD CONSTRAINT fk_385 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Empleados fk_386; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Empleados"
    ADD CONSTRAINT fk_386 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Empleados fk_387; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Empleados"
    ADD CONSTRAINT fk_387 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Departamentos fk_388; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Departamentos"
    ADD CONSTRAINT fk_388 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Departamentos fk_389; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Departamentos"
    ADD CONSTRAINT fk_389 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Departamentos fk_390; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Departamentos"
    ADD CONSTRAINT fk_390 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Puestos fk_391; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Puestos"
    ADD CONSTRAINT fk_391 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Puestos fk_392; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Puestos"
    ADD CONSTRAINT fk_392 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Puestos fk_393; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Puestos"
    ADD CONSTRAINT fk_393 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DepartamentosPuestos fk_394; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DepartamentosPuestos"
    ADD CONSTRAINT fk_394 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DepartamentosPuestos fk_395; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DepartamentosPuestos"
    ADD CONSTRAINT fk_395 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DepartamentosPuestos fk_396; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DepartamentosPuestos"
    ADD CONSTRAINT fk_396 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: EmpleadosPuestos fk_397; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."EmpleadosPuestos"
    ADD CONSTRAINT fk_397 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: EmpleadosPuestos fk_398; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."EmpleadosPuestos"
    ADD CONSTRAINT fk_398 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: EmpleadosPuestos fk_399; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."EmpleadosPuestos"
    ADD CONSTRAINT fk_399 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: CredencialesDeEmpleados fk_400; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CredencialesDeEmpleados"
    ADD CONSTRAINT fk_400 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: CredencialesDeEmpleados fk_401; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CredencialesDeEmpleados"
    ADD CONSTRAINT fk_401 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: CredencialesDeEmpleados fk_402; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CredencialesDeEmpleados"
    ADD CONSTRAINT fk_402 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: RegistrosDeAccesos fk_403; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."RegistrosDeAccesos"
    ADD CONSTRAINT fk_403 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: RegistrosDeAccesos fk_404; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."RegistrosDeAccesos"
    ADD CONSTRAINT fk_404 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: RegistrosDeAccesos fk_405; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."RegistrosDeAccesos"
    ADD CONSTRAINT fk_405 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Tripulaciones fk_406; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Tripulaciones"
    ADD CONSTRAINT fk_406 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Tripulaciones fk_407; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Tripulaciones"
    ADD CONSTRAINT fk_407 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Tripulaciones fk_408; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Tripulaciones"
    ADD CONSTRAINT fk_408 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Tiendas fk_409; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Tiendas"
    ADD CONSTRAINT fk_409 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Tiendas fk_410; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Tiendas"
    ADD CONSTRAINT fk_410 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Tiendas fk_411; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Tiendas"
    ADD CONSTRAINT fk_411 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Clientes fk_412; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Clientes"
    ADD CONSTRAINT fk_412 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Clientes fk_413; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Clientes"
    ADD CONSTRAINT fk_413 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Clientes fk_414; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Clientes"
    ADD CONSTRAINT fk_414 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Productos fk_415; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Productos"
    ADD CONSTRAINT fk_415 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Productos fk_416; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Productos"
    ADD CONSTRAINT fk_416 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Productos fk_417; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Productos"
    ADD CONSTRAINT fk_417 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Proveedores fk_418; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Proveedores"
    ADD CONSTRAINT fk_418 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Proveedores fk_419; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Proveedores"
    ADD CONSTRAINT fk_419 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Proveedores fk_420; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Proveedores"
    ADD CONSTRAINT fk_420 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ComprasDeProductos fk_421; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ComprasDeProductos"
    ADD CONSTRAINT fk_421 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ComprasDeProductos fk_422; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ComprasDeProductos"
    ADD CONSTRAINT fk_422 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ComprasDeProductos fk_423; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ComprasDeProductos"
    ADD CONSTRAINT fk_423 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDePedidos fk_424; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDePedidos"
    ADD CONSTRAINT fk_424 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDePedidos fk_425; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDePedidos"
    ADD CONSTRAINT fk_425 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDePedidos fk_426; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDePedidos"
    ADD CONSTRAINT fk_426 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDeComprasDeProductos fk_427; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeComprasDeProductos"
    ADD CONSTRAINT fk_427 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDeComprasDeProductos fk_428; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeComprasDeProductos"
    ADD CONSTRAINT fk_428 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDeComprasDeProductos fk_429; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeComprasDeProductos"
    ADD CONSTRAINT fk_429 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: VentasDeProductos fk_430; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."VentasDeProductos"
    ADD CONSTRAINT fk_430 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: VentasDeProductos fk_431; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."VentasDeProductos"
    ADD CONSTRAINT fk_431 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: VentasDeProductos fk_432; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."VentasDeProductos"
    ADD CONSTRAINT fk_432 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDeVentasDeProductos fk_433; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeVentasDeProductos"
    ADD CONSTRAINT fk_433 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDeVentasDeProductos fk_434; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeVentasDeProductos"
    ADD CONSTRAINT fk_434 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDeVentasDeProductos fk_435; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeVentasDeProductos"
    ADD CONSTRAINT fk_435 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDeFacturas fk_436; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeFacturas"
    ADD CONSTRAINT fk_436 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDeFacturas fk_437; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeFacturas"
    ADD CONSTRAINT fk_437 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDeFacturas fk_438; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeFacturas"
    ADD CONSTRAINT fk_438 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: NotasDeCreditos fk_439; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."NotasDeCreditos"
    ADD CONSTRAINT fk_439 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: NotasDeCreditos fk_440; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."NotasDeCreditos"
    ADD CONSTRAINT fk_440 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: NotasDeCreditos fk_441; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."NotasDeCreditos"
    ADD CONSTRAINT fk_441 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDeNotasDeCreditos fk_442; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeNotasDeCreditos"
    ADD CONSTRAINT fk_442 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDeNotasDeCreditos fk_443; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeNotasDeCreditos"
    ADD CONSTRAINT fk_443 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDeNotasDeCreditos fk_444; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeNotasDeCreditos"
    ADD CONSTRAINT fk_444 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Impuestos fk_445; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Impuestos"
    ADD CONSTRAINT fk_445 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Impuestos fk_446; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Impuestos"
    ADD CONSTRAINT fk_446 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Impuestos fk_447; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Impuestos"
    ADD CONSTRAINT fk_447 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ImpuestosDeDetallesDeFacturas fk_448; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ImpuestosDeDetallesDeFacturas"
    ADD CONSTRAINT fk_448 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ImpuestosDeDetallesDeFacturas fk_449; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ImpuestosDeDetallesDeFacturas"
    ADD CONSTRAINT fk_449 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ImpuestosDeDetallesDeFacturas fk_450; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ImpuestosDeDetallesDeFacturas"
    ADD CONSTRAINT fk_450 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ContratosDeTelecomunicaciones fk_451; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ContratosDeTelecomunicaciones"
    ADD CONSTRAINT fk_451 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ContratosDeTelecomunicaciones fk_452; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ContratosDeTelecomunicaciones"
    ADD CONSTRAINT fk_452 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: ContratosDeTelecomunicaciones fk_453; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."ContratosDeTelecomunicaciones"
    ADD CONSTRAINT fk_453 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: LineasTelefonicas fk_454; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."LineasTelefonicas"
    ADD CONSTRAINT fk_454 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: LineasTelefonicas fk_455; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."LineasTelefonicas"
    ADD CONSTRAINT fk_455 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: LineasTelefonicas fk_456; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."LineasTelefonicas"
    ADD CONSTRAINT fk_456 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Telefonos fk_457; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Telefonos"
    ADD CONSTRAINT fk_457 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Telefonos fk_458; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Telefonos"
    ADD CONSTRAINT fk_458 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Telefonos fk_459; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Telefonos"
    ADD CONSTRAINT fk_459 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Llamadas fk_460; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Llamadas"
    ADD CONSTRAINT fk_460 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Llamadas fk_461; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Llamadas"
    ADD CONSTRAINT fk_461 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Llamadas fk_462; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Llamadas"
    ADD CONSTRAINT fk_462 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: RedesDeInternet fk_463; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."RedesDeInternet"
    ADD CONSTRAINT fk_463 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: RedesDeInternet fk_464; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."RedesDeInternet"
    ADD CONSTRAINT fk_464 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: RedesDeInternet fk_465; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."RedesDeInternet"
    ADD CONSTRAINT fk_465 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: PuntosDeAcceso fk_466; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PuntosDeAcceso"
    ADD CONSTRAINT fk_466 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: PuntosDeAcceso fk_467; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PuntosDeAcceso"
    ADD CONSTRAINT fk_467 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: PuntosDeAcceso fk_468; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PuntosDeAcceso"
    ADD CONSTRAINT fk_468 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: PoliticasDeAccesos fk_469; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PoliticasDeAccesos"
    ADD CONSTRAINT fk_469 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: PoliticasDeAccesos fk_470; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PoliticasDeAccesos"
    ADD CONSTRAINT fk_470 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: PoliticasDeAccesos fk_471; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."PoliticasDeAccesos"
    ADD CONSTRAINT fk_471 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: SesionesDeInternet fk_472; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."SesionesDeInternet"
    ADD CONSTRAINT fk_472 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: SesionesDeInternet fk_473; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."SesionesDeInternet"
    ADD CONSTRAINT fk_473 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: SesionesDeInternet fk_474; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."SesionesDeInternet"
    ADD CONSTRAINT fk_474 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DefinicionesDePermisos fk_475; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DefinicionesDePermisos"
    ADD CONSTRAINT fk_475 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DefinicionesDePermisos fk_476; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DefinicionesDePermisos"
    ADD CONSTRAINT fk_476 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DefinicionesDePermisos fk_477; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DefinicionesDePermisos"
    ADD CONSTRAINT fk_477 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDeCambios fk_478; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeCambios"
    ADD CONSTRAINT fk_478 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDeCambios fk_479; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeCambios"
    ADD CONSTRAINT fk_479 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DetallesDeCambios fk_480; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DetallesDeCambios"
    ADD CONSTRAINT fk_480 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Ventas fk_481; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Ventas"
    ADD CONSTRAINT fk_481 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Ventas fk_482; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Ventas"
    ADD CONSTRAINT fk_482 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Ventas fk_483; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Ventas"
    ADD CONSTRAINT fk_483 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DiasDeSemanas fk_484; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DiasDeSemanas"
    ADD CONSTRAINT fk_484 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DiasDeSemanas fk_485; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DiasDeSemanas"
    ADD CONSTRAINT fk_485 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: DiasDeSemanas fk_486; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."DiasDeSemanas"
    ADD CONSTRAINT fk_486 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: HorariosDias fk_487; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."HorariosDias"
    ADD CONSTRAINT fk_487 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: HorariosDias fk_488; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."HorariosDias"
    ADD CONSTRAINT fk_488 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: HorariosDias fk_489; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."HorariosDias"
    ADD CONSTRAINT fk_489 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: CodigosPostales fk_490; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CodigosPostales"
    ADD CONSTRAINT fk_490 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: CodigosPostales fk_491; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CodigosPostales"
    ADD CONSTRAINT fk_491 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: CodigosPostales fk_492; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."CodigosPostales"
    ADD CONSTRAINT fk_492 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Monedas fk_493; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Monedas"
    ADD CONSTRAINT fk_493 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Monedas fk_494; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Monedas"
    ADD CONSTRAINT fk_494 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: Monedas fk_495; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."Monedas"
    ADD CONSTRAINT fk_495 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeIdentificaciones fk_496; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeIdentificaciones"
    ADD CONSTRAINT fk_496 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeIdentificaciones fk_497; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeIdentificaciones"
    ADD CONSTRAINT fk_497 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: TiposDeIdentificaciones fk_498; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."TiposDeIdentificaciones"
    ADD CONSTRAINT fk_498 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: IdentificacionesDePasajeros fk_499; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."IdentificacionesDePasajeros"
    ADD CONSTRAINT fk_499 FOREIGN KEY ("CreadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: IdentificacionesDePasajeros fk_500; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."IdentificacionesDePasajeros"
    ADD CONSTRAINT fk_500 FOREIGN KEY ("ModificadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- Name: IdentificacionesDePasajeros fk_501; Type: FK CONSTRAINT; Schema: dbo; Owner: -
--

ALTER TABLE ONLY dbo."IdentificacionesDePasajeros"
    ADD CONSTRAINT fk_501 FOREIGN KEY ("EliminadoPor") REFERENCES dbo."Usuarios"("IdUsuario") DEFERRABLE;


--
-- PostgreSQL database dump complete
--

\unrestrict rD4hWCbaPp4fxH4ZilMyMRaueYopJtDbcjBYgTV1G5MGUO9IlwDRREFJqnt1ZMt

