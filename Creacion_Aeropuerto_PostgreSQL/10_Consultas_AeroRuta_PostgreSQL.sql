/*
 AeroRuta · Diez consultas de álgebra relacional y SQL
 Ejecuta este archivo en la base Aeropuerto. Cada bloque es independiente.
 Notación formal: σ selección, π proyección, ρ renombramiento, ⋈ combinación
 interna con predicado, ⟕ combinación externa izquierda, γ agrupación,
 ∪ unión, − diferencia y → alias de atributo calculado.
 Act(R) = σ_{Estatus = verdadero}(R). ρ_x(R) califica los atributos con x.
 H es el instante UTC de la consulta. D es la fecha local de Ciudad de México.
 Prog(n) = σ_{EstadoVuelo='PROGRAMADO' ∧ H ≤ SalidaProgramada < H+n días}(Act(Vuelos)).
 PagoOk = σ_{EstadoPago='CONFIRMADO'}(Act(Pagos)).
 Los límites superiores de los intervalos de vuelos son exclusivos.
 Las cláusulas ORDER BY ordenan la presentación de los resultados.
*/


-- 01 · Aeropuertos activos por ciudad, estado y país
/*
 Formalización
 A = ρ_a(Act(Aeropuertos)), C = ρ_c(Act(Ciudades)),
 E = ρ_e(Act(Estados)), P = ρ_p(Act(Paises)).
 R1 = π_{a.IdAeropuerto, a.CodigoIATA, a.Nombre→aeropuerto,
         c.Nombre→ciudad, e.Nombre→estado, p.Nombre→pais, a.ZonaHoraria}
      (((A ⋈_{a.IdCiudad=c.IdCiudad} C) ⋈_{c.IdEstado=e.IdEstado} E)
          ⋈_{e.IdPais=p.IdPais} P).
*/
SELECT a."IdAeropuerto", a."CodigoIATA", a."Nombre" AS aeropuerto,
       c."Nombre" AS ciudad, e."Nombre" AS estado, p."Nombre" AS pais,
       a."ZonaHoraria"
FROM dbo."Aeropuertos" AS a
INNER JOIN dbo."Ciudades" AS c ON c."IdCiudad" = a."IdCiudad"
INNER JOIN dbo."Estados" AS e ON e."IdEstado" = c."IdEstado"
INNER JOIN dbo."Paises" AS p ON p."IdPais" = e."IdPais"
WHERE a."Estatus" = TRUE AND c."Estatus" = TRUE
  AND e."Estatus" = TRUE AND p."Estatus" = TRUE
ORDER BY pais, ciudad, a."CodigoIATA";

-- 02 · Vuelos de MEX a CUN en los próximos 365 días
/*
 Formalización
 V = ρ_v(Prog(365)), A = ρ_a(Act(Aerolineas)),
 O = ρ_o(Act(Aeropuertos)), Dst = ρ_d(Act(Aeropuertos)).
 J = ((V ⋈_{v.IdAerolinea=a.IdAerolinea} A)
           ⋈_{v.IdAeropuertoOrigen=o.IdAeropuerto} O)
           ⋈_{v.IdAeropuertoDestino=d.IdAeropuerto} Dst.
 R2 = π_{v.IdVuelo, v.NumeroVuelo, a.Nombre→aerolinea,
         o.CodigoIATA→origen, d.CodigoIATA→destino,
         v.SalidaProgramada→salida_utc, v.LlegadaProgramada→llegada_utc}
      (σ_{o.CodigoIATA='MEX' ∧ d.CodigoIATA='CUN'}(J)).
*/
WITH reloj AS (SELECT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC') AS ahora)
SELECT v."IdVuelo", v."NumeroVuelo", a."Nombre" AS aerolinea,
       o."CodigoIATA" AS origen, d."CodigoIATA" AS destino,
       v."SalidaProgramada" AS salida_utc, v."LlegadaProgramada" AS llegada_utc
FROM dbo."Vuelos" AS v
INNER JOIN dbo."Aerolineas" AS a ON a."IdAerolinea" = v."IdAerolinea"
INNER JOIN dbo."Aeropuertos" AS o ON o."IdAeropuerto" = v."IdAeropuertoOrigen"
INNER JOIN dbo."Aeropuertos" AS d ON d."IdAeropuerto" = v."IdAeropuertoDestino"
CROSS JOIN reloj AS r
WHERE v."Estatus" = TRUE AND v."EstadoVuelo" = 'PROGRAMADO'
  AND a."Estatus" = TRUE AND o."Estatus" = TRUE AND d."Estatus" = TRUE
  AND o."CodigoIATA" = 'MEX' AND d."CodigoIATA" = 'CUN'
  AND v."SalidaProgramada" >= r.ahora AND v."SalidaProgramada" < (r.ahora + INTERVAL '365 days')
ORDER BY salida_utc, v."IdVuelo";

-- 03 · Tarifa mínima en MXN por vuelo con salida de MEX en los próximos 7 días
/*
 Formalización
 O = ρ_o(σ_{CodigoIATA='MEX'}(Act(Aeropuertos))), V = ρ_v(Prog(7)).
 Vm = ρ_v(π_{v.IdVuelo, v.NumeroVuelo, v.SalidaProgramada}
                (V ⋈_{v.IdAeropuertoOrigen=o.IdAeropuerto} O)).
 T = π_{t.IdTarifaVuelo, t.IdVuelo, t.Nombre, t.PrecioReferencia, m.CodigoISO3}
     (σ_{m.CodigoISO3='MXN' ∧ t.PrecioReferencia>0}
       ((ρ_t(Act(TarifasDeVuelos)) ⋈_{t.IdMoneda=m.IdMoneda} ρ_m(Act(Monedas)))
          ⋈_{t.IdVuelo=v.IdVuelo} Vm)).
 L = ρ_l(γ_{IdVuelo; MIN(PrecioReferencia)→minimo}(T)), Tr = ρ_t(T).
 R3 = π_{v.IdVuelo, v.NumeroVuelo, v.SalidaProgramada→salida_utc,
         t.IdTarifaVuelo, t.Nombre→tarifa, t.PrecioReferencia, t.CodigoISO3}
      ((Vm ⋈_{v.IdVuelo=t.IdVuelo} Tr)
         ⋈_{t.IdVuelo=l.IdVuelo ∧ t.PrecioReferencia=l.minimo} L).
 Un empate conserva todas las tarifas con el precio mínimo.
*/
WITH reloj AS (SELECT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC') AS ahora),
vuelos_mex AS (
    SELECT v."IdVuelo", v."NumeroVuelo", v."SalidaProgramada"
    FROM dbo."Vuelos" AS v
    INNER JOIN dbo."Aeropuertos" AS o ON o."IdAeropuerto" = v."IdAeropuertoOrigen"
    CROSS JOIN reloj AS r
    WHERE v."Estatus" = TRUE AND v."EstadoVuelo" = 'PROGRAMADO'
      AND o."Estatus" = TRUE AND o."CodigoIATA" = 'MEX'
      AND v."SalidaProgramada" >= r.ahora AND v."SalidaProgramada" < (r.ahora + INTERVAL '7 days')
),
tarifas_mxn AS (
    SELECT t."IdTarifaVuelo", t."IdVuelo", t."Nombre", t."PrecioReferencia", m."CodigoISO3"
    FROM dbo."TarifasDeVuelos" AS t
    INNER JOIN dbo."Monedas" AS m ON m."IdMoneda" = t."IdMoneda"
    INNER JOIN vuelos_mex AS v ON v."IdVuelo" = t."IdVuelo"
    WHERE t."Estatus" = TRUE AND m."Estatus" = TRUE AND m."CodigoISO3" = 'MXN'
      AND t."PrecioReferencia" > 0
)
SELECT v."IdVuelo", v."NumeroVuelo", v."SalidaProgramada" AS salida_utc,
       t."IdTarifaVuelo", t."Nombre" AS tarifa, t."PrecioReferencia", t."CodigoISO3"
FROM tarifas_mxn AS t
INNER JOIN vuelos_mex AS v ON v."IdVuelo" = t."IdVuelo"
WHERE t."PrecioReferencia" = (
      SELECT MIN(t2."PrecioReferencia")
      FROM tarifas_mxn AS t2
      WHERE t2."IdVuelo" = t."IdVuelo"
  )
ORDER BY salida_utc, v."IdVuelo", t."IdTarifaVuelo";

-- 04 · Rutas con al menos 5 vuelos por aerolínea en los próximos 30 días
/*
 Formalización
 V = ρ_v(Prog(30)), A = ρ_a(Act(Aerolineas)),
 O = ρ_o(Act(Aeropuertos)), Dst = ρ_d(Act(Aeropuertos)).
 J = ((V ⋈_{v.IdAerolinea=a.IdAerolinea} A)
           ⋈_{v.IdAeropuertoOrigen=o.IdAeropuerto} O)
           ⋈_{v.IdAeropuertoDestino=d.IdAeropuerto} Dst.
 G = γ_{a.IdAerolinea, a.Nombre→aerolinea, o.CodigoIATA→origen,
         d.CodigoIATA→destino; COUNT(v.IdVuelo)→vuelos_programados}(J).
 R4 = σ_{vuelos_programados≥5}(G).
*/
WITH reloj AS (SELECT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC') AS ahora)
SELECT a."IdAerolinea", a."Nombre" AS aerolinea, o."CodigoIATA" AS origen,
       d."CodigoIATA" AS destino, COUNT(v."IdVuelo") AS vuelos_programados
FROM dbo."Vuelos" AS v
INNER JOIN dbo."Aerolineas" AS a ON a."IdAerolinea" = v."IdAerolinea"
INNER JOIN dbo."Aeropuertos" AS o ON o."IdAeropuerto" = v."IdAeropuertoOrigen"
INNER JOIN dbo."Aeropuertos" AS d ON d."IdAeropuerto" = v."IdAeropuertoDestino"
CROSS JOIN reloj AS r
WHERE v."Estatus" = TRUE AND v."EstadoVuelo" = 'PROGRAMADO'
  AND a."Estatus" = TRUE AND o."Estatus" = TRUE AND d."Estatus" = TRUE
  AND v."SalidaProgramada" >= r.ahora AND v."SalidaProgramada" < (r.ahora + INTERVAL '30 days')
GROUP BY a."IdAerolinea", a."Nombre", o."CodigoIATA", d."CodigoIATA"
HAVING COUNT(v."IdVuelo") >= 5
ORDER BY vuelos_programados DESC, a."IdAerolinea", origen, destino;

-- 05 · Boletos con pago confirmado y sin check-in activo
/*
 Formalización
 B = ρ_b(Act(Boletos)), S = ρ_s(Act(VentasDeBoletos)), P = ρ_p(PagoOk).
 J = π_{b.IdBoleto, b.CodigoBoleto, b.FechaEmision, s.IdVuelo}
      ((B ⋈_{b.IdVentaBoleto=s.IdVentaBoleto} S) ⋈_{s.IdPago=p.IdPago} P).
 Pendientes = π_{IdBoleto}(J) − π_{IdBoleto}(Act(CheckIns)).
 Jp = ρ_j(J), X = ρ_x(Pendientes), V = ρ_v(Vuelos).
 R5 = π_{j.IdBoleto, j.CodigoBoleto, v.NumeroVuelo,
         j.FechaEmision→emision_utc, v.SalidaProgramada→salida_utc}
      ((Jp ⋈_{j.IdBoleto=x.IdBoleto} X) ⋈_{j.IdVuelo=v.IdVuelo} V).
*/
WITH pagados AS (
    SELECT b."IdBoleto", b."CodigoBoleto", b."FechaEmision", s."IdVuelo"
    FROM dbo."Boletos" AS b
    INNER JOIN dbo."VentasDeBoletos" AS s ON s."IdVentaBoleto" = b."IdVentaBoleto"
    INNER JOIN dbo."Pagos" AS p ON p."IdPago" = s."IdPago"
    WHERE b."Estatus" = TRUE AND s."Estatus" = TRUE AND p."Estatus" = TRUE
      AND p."EstadoPago" = 'CONFIRMADO'
),
pendientes AS (
    SELECT "IdBoleto" FROM pagados
    EXCEPT
    SELECT c."IdBoleto" FROM dbo."CheckIns" AS c WHERE c."Estatus" = TRUE
)
SELECT j."IdBoleto", j."CodigoBoleto", v."NumeroVuelo",
       j."FechaEmision" AS emision_utc, v."SalidaProgramada" AS salida_utc
FROM pagados AS j
INNER JOIN pendientes AS x ON x."IdBoleto" = j."IdBoleto"
INNER JOIN dbo."Vuelos" AS v ON v."IdVuelo" = j."IdVuelo"
ORDER BY emision_utc DESC, j."IdBoleto";

-- 06 · Pagos confirmados de ventas de boletos, agrupados por moneda
/*
 Formalización
 S = π_{IdPago}(Act(VentasDeBoletos)).
 P = ρ_p(PagoOk), Q = ρ_s(S), M = ρ_m(Monedas).
 J = (P ⋈_{p.IdPago=s.IdPago} Q) ⋈_{p.IdMoneda=m.IdMoneda} M.
 R6 = γ_{m.CodigoISO3; COUNT(p.IdPago)→pagos_confirmados,
         SUM(p.Monto)→total_pagado}(J).
 La proyección de S reúne IdPago distintos. EXISTS aporta esa semántica sin
 multiplicar el importe si el pago cubre varios segmentos.
*/
SELECT m."CodigoISO3", COUNT(p."IdPago") AS pagos_confirmados,
       SUM(p."Monto") AS total_pagado
FROM dbo."Pagos" AS p
INNER JOIN dbo."Monedas" AS m ON m."IdMoneda" = p."IdMoneda"
WHERE p."Estatus" = TRUE AND p."EstadoPago" = 'CONFIRMADO'
  AND EXISTS (
      SELECT 1 FROM dbo."VentasDeBoletos" AS s
      WHERE s."IdPago" = p."IdPago" AND s."Estatus" = TRUE
  )
GROUP BY m."CodigoISO3"
ORDER BY m."CodigoISO3";

-- 07 · Piezas y peso de equipaje por cada check-in activo
/*
 Formalización
 C = ρ_c(Act(CheckIns)), B = ρ_b(Act(Boletos)), E = ρ_e(Act(Equipajes)).
 J = (C ⋈_{c.IdBoleto=b.IdBoleto} B) ⟕_{c.IdCheckIn=e.IdCheckIn} E.
 G = γ_{c.IdCheckIn, b.CodigoBoleto, c.FechaHoraCheckIn;
         COUNT(e.IdEquipaje)→piezas, SUM(e.PesoKg)→peso}(J).
 R7 = π_{IdCheckIn, CodigoBoleto, FechaHoraCheckIn→check_in_utc,
         piezas, COALESCE(peso,0)→peso_total_kg}(G).
*/
SELECT c."IdCheckIn", b."CodigoBoleto", c."FechaHoraCheckIn" AS check_in_utc,
       COUNT(e."IdEquipaje") AS piezas, COALESCE(SUM(e."PesoKg"), 0) AS peso_total_kg
FROM dbo."CheckIns" AS c
INNER JOIN dbo."Boletos" AS b ON b."IdBoleto" = c."IdBoleto"
LEFT JOIN dbo."Equipajes" AS e ON e."IdCheckIn" = c."IdCheckIn"
                             AND e."Estatus" = TRUE
WHERE c."Estatus" = TRUE AND b."Estatus" = TRUE
GROUP BY c."IdCheckIn", b."CodigoBoleto", c."FechaHoraCheckIn"
ORDER BY check_in_utc DESC, c."IdCheckIn";

-- 08 · Ocupación confirmada por clase en vuelos MEX–CUN de los próximos 3 días
/*
 Formalización
 O = ρ_o(σ_{CodigoIATA='MEX'}(Act(Aeropuertos))),
 Dst = ρ_d(σ_{CodigoIATA='CUN'}(Act(Aeropuertos))).
 V = ρ_v(π_{u.IdVuelo, u.NumeroVuelo, u.SalidaProgramada, u.IdAvion}
      ((ρ_u(Prog(3)) ⋈_{u.IdAeropuertoOrigen=o.IdAeropuerto} O)
                      ⋈_{u.IdAeropuertoDestino=d.IdAeropuerto} Dst)).
 B = ρ_b(σ_{IdAsiento no nulo}(Act(Boletos))), S = ρ_s(Act(VentasDeBoletos)),
 P = ρ_p(PagoOk).
 Oc = ρ_q(π_{s.IdVuelo, b.IdAsiento}
          ((B ⋈_{b.IdVentaBoleto=s.IdVentaBoleto} S) ⋈_{s.IdPago=p.IdPago} P)).
 A = ρ_a(Act(Asientos)), C = ρ_c(Act(ClasesDeVuelos)).
 J = ((V ⋈_{v.IdAvion=a.IdAvion} A) ⋈_{a.IdClaseVuelo=c.IdClaseVuelo} C)
       ⟕_{v.IdVuelo=q.IdVuelo ∧ a.IdAsiento=q.IdAsiento} Oc.
 R8 = γ_{v.IdVuelo, v.NumeroVuelo, v.SalidaProgramada→salida_utc,
         c.IdClaseVuelo, c.Nombre→clase; COUNT(a.IdAsiento)→asientos_activos,
         COUNT(q.IdAsiento)→asientos_confirmados}(J).
*/
WITH reloj AS (SELECT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC') AS ahora),
vuelos_ruta AS (
    SELECT u."IdVuelo", u."NumeroVuelo", u."SalidaProgramada", u."IdAvion"
    FROM dbo."Vuelos" AS u
    INNER JOIN dbo."Aeropuertos" AS o ON o."IdAeropuerto" = u."IdAeropuertoOrigen"
    INNER JOIN dbo."Aeropuertos" AS d ON d."IdAeropuerto" = u."IdAeropuertoDestino"
    CROSS JOIN reloj AS r
    WHERE u."Estatus" = TRUE AND u."EstadoVuelo" = 'PROGRAMADO'
      AND o."Estatus" = TRUE AND d."Estatus" = TRUE
      AND o."CodigoIATA" = 'MEX' AND d."CodigoIATA" = 'CUN'
      AND u."SalidaProgramada" >= r.ahora AND u."SalidaProgramada" < (r.ahora + INTERVAL '3 days')
),
ocupados AS (
    SELECT DISTINCT s."IdVuelo", b."IdAsiento"
    FROM dbo."Boletos" AS b
    INNER JOIN dbo."VentasDeBoletos" AS s ON s."IdVentaBoleto" = b."IdVentaBoleto"
    INNER JOIN dbo."Pagos" AS p ON p."IdPago" = s."IdPago"
    WHERE b."Estatus" = TRUE AND s."Estatus" = TRUE AND p."Estatus" = TRUE
      AND p."EstadoPago" = 'CONFIRMADO' AND b."IdAsiento" IS NOT NULL
)
SELECT v."IdVuelo", v."NumeroVuelo", v."SalidaProgramada" AS salida_utc,
       c."IdClaseVuelo", c."Nombre" AS clase, COUNT(a."IdAsiento") AS asientos_activos,
       COUNT(q."IdAsiento") AS asientos_confirmados
FROM vuelos_ruta AS v
INNER JOIN dbo."Asientos" AS a ON a."IdAvion" = v."IdAvion"
INNER JOIN dbo."ClasesDeVuelos" AS c ON c."IdClaseVuelo" = a."IdClaseVuelo"
LEFT JOIN ocupados AS q ON q."IdVuelo" = v."IdVuelo" AND q."IdAsiento" = a."IdAsiento"
WHERE a."Estatus" = TRUE AND c."Estatus" = TRUE
GROUP BY v."IdVuelo", v."NumeroVuelo", v."SalidaProgramada",
         c."IdClaseVuelo", c."Nombre"
ORDER BY salida_utc, v."IdVuelo", c."IdClaseVuelo";

-- 09 · Aeropuertos con una salida o llegada programada en los próximos 30 días
/*
 Formalización
 Lleg(n) = σ_{EstadoVuelo='PROGRAMADO' ∧ H ≤ LlegadaProgramada < H+n días}(Act(Vuelos)).
 O = ρ_{IdAeropuerto←IdAeropuertoOrigen}(π_{IdAeropuertoOrigen}(Prog(30))).
 Dst = ρ_{IdAeropuerto←IdAeropuertoDestino}(π_{IdAeropuertoDestino}(Lleg(30))).
 A = ρ_a(Act(Aeropuertos)), X = ρ_x(O ∪ Dst).
 R9 = π_{a.IdAeropuerto, a.CodigoIATA, a.Nombre→aeropuerto}
      (A ⋈_{a.IdAeropuerto=x.IdAeropuerto} X).
*/
WITH reloj AS (SELECT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC') AS ahora),
programados AS (
    SELECT v."IdAeropuertoOrigen", v."IdAeropuertoDestino",
           v."SalidaProgramada", v."LlegadaProgramada"
    FROM dbo."Vuelos" AS v
    WHERE v."Estatus" = TRUE AND v."EstadoVuelo" = 'PROGRAMADO'
),
con_movimiento AS (
    SELECT v."IdAeropuertoOrigen" AS id_aeropuerto
    FROM programados AS v CROSS JOIN reloj AS r
    WHERE v."SalidaProgramada" >= r.ahora AND v."SalidaProgramada" < (r.ahora + INTERVAL '30 days')
    UNION
    SELECT v."IdAeropuertoDestino" AS id_aeropuerto
    FROM programados AS v CROSS JOIN reloj AS r
    WHERE v."LlegadaProgramada" >= r.ahora AND v."LlegadaProgramada" < (r.ahora + INTERVAL '30 days')
)
SELECT a."IdAeropuerto", a."CodigoIATA", a."Nombre" AS aeropuerto
FROM con_movimiento AS x
INNER JOIN dbo."Aeropuertos" AS a ON a."IdAeropuerto" = x.id_aeropuerto
WHERE a."Estatus" = TRUE
ORDER BY a."CodigoIATA", a."IdAeropuerto";

-- 10 · Tarifas vigentes por aeropuerto para transporte terrestre
/*
 Formalización
 T = ρ_t(σ_{VigenciaInicio≤D ∧ (VigenciaFin es nulo ∨ VigenciaFin≥D)}
          (Act(TarifasDeTransportes))).
 R = ρ_r(Act(RutasDeTransportes)), A = ρ_a(Act(Aeropuertos)),
 M = ρ_m(Act(Monedas)).
 J = ((T ⋈_{t.IdRutaTransporte=r.IdRutaTransporte} R)
          ⋈_{r.IdAeropuerto=a.IdAeropuerto} A) ⋈_{t.IdMoneda=m.IdMoneda} M.
 R10 = π_{t.IdTarifaTransporte, a.CodigoIATA→aeropuerto, r.Nombre→ruta,
          r.Origen, r.Destino, t.Nombre→tarifa, t.Precio,
          m.CodigoISO3→moneda, t.VigenciaInicio, t.VigenciaFin}(J).
*/
WITH calendario AS (SELECT CAST(CURRENT_TIMESTAMP AT TIME ZONE 'America/Mexico_City' AS date) AS hoy)
SELECT t."IdTarifaTransporte", a."CodigoIATA" AS aeropuerto, r."Nombre" AS ruta,
       r."Origen", r."Destino", t."Nombre" AS tarifa, t."Precio",
       m."CodigoISO3" AS moneda, t."VigenciaInicio", t."VigenciaFin"
FROM dbo."TarifasDeTransportes" AS t
INNER JOIN dbo."RutasDeTransportes" AS r ON r."IdRutaTransporte" = t."IdRutaTransporte"
INNER JOIN dbo."Aeropuertos" AS a ON a."IdAeropuerto" = r."IdAeropuerto"
INNER JOIN dbo."Monedas" AS m ON m."IdMoneda" = t."IdMoneda"
CROSS JOIN calendario AS f
WHERE t."Estatus" = TRUE AND r."Estatus" = TRUE
  AND a."Estatus" = TRUE AND m."Estatus" = TRUE
  AND t."VigenciaInicio" <= f.hoy AND (t."VigenciaFin" IS NULL OR t."VigenciaFin" >= f.hoy)
ORDER BY aeropuerto, ruta, moneda, t."Precio", t."IdTarifaTransporte";
