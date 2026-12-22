-- ============================================================
-- REPORTE DE COBRANZAS IPS
-- ------------------------------------------------------------
-- Actividad 173: dato variable de actividades.variable.variables
-- (jsonb, claves "motivo" y "otro"), unida por
-- actividad_uuid = actividad.uuid.
-- Actividad 746: campo actividad.descripcion.
-- ============================================================
SELECT
   c.id AS cobranza,
   c.resolucion AS resolucion,
   TO_CHAR(c.fecha, 'DD-MM-YYYY') AS fecha_remesa,
   ag.agencia_id AS agencia,
   coord.coordinador AS coordinador,
   em.rut,
   NULLIF(UPPER(TRIM(em.dv)), '') AS dig,
   em.razon_social AS nombre,
   cr.rit AS rol,
   tr.tribunal AS juzgado,
   tr.id AS codigo_super,
   COALESCE(de.monto_resolucion, 0) AS monto,
   c.producto_id AS codigo_cliente,
   -- FECHAS DE ACTIVIDADES
   TO_CHAR(act.fecha_17, 'DD-MM-YYYY') AS fecha_17,
   TO_CHAR(act.fecha_18, 'DD-MM-YYYY') AS fecha_18,
   TO_CHAR(act.fecha_26, 'DD-MM-YYYY') AS fecha_26,
   TO_CHAR(act.fecha_39, 'DD-MM-YYYY') AS fecha_39,
   TO_CHAR(act.fecha_44, 'DD-MM-YYYY') AS fecha_44,
   TO_CHAR(act.fecha_52, 'DD-MM-YYYY') AS fecha_52,
   TO_CHAR(act.fecha_82, 'DD-MM-YYYY') AS fecha_82,
   TO_CHAR(act.fecha_114, 'DD-MM-YYYY') AS fecha_114,
   TO_CHAR(act.fecha_142, 'DD-MM-YYYY') AS fecha_142,
   TO_CHAR(act.fecha_144, 'DD-MM-YYYY') AS fecha_144,
   TO_CHAR(act.fecha_171, 'DD-MM-YYYY') AS fecha_171,
   TO_CHAR(act.fecha_172, 'DD-MM-YYYY') AS fecha_172,
   TO_CHAR(act.fecha_173, 'DD-MM-YYYY') AS fecha_173,
   var173.dato AS glosa_173,
   TO_CHAR(act.fecha_197, 'DD-MM-YYYY') AS fecha_197,
   TO_CHAR(act.fecha_205, 'DD-MM-YYYY') AS fecha_205,
   TO_CHAR(act.fecha_demanda_proveida, 'DD-MM-YYYY') AS "Demanda Proveída",
   TO_CHAR(act.fecha_207, 'DD-MM-YYYY') AS fecha_207,
   TO_CHAR(act.fecha_209, 'DD-MM-YYYY') AS fecha_209,
   TO_CHAR(act.fecha_211, 'DD-MM-YYYY') AS fecha_211,
   TO_CHAR(act.fecha_212, 'DD-MM-YYYY') AS fecha_212,
   TO_CHAR(act.fecha_231, 'DD-MM-YYYY') AS fecha_231,
   TO_CHAR(act.fecha_234, 'DD-MM-YYYY') AS fecha_234,
   TO_CHAR(act.fecha_321, 'DD-MM-YYYY') AS fecha_321,
   TO_CHAR(act.fecha_325, 'DD-MM-YYYY') AS fecha_325,
   TO_CHAR(act.fecha_326, 'DD-MM-YYYY') AS fecha_326,
   TO_CHAR(act.fecha_notificacion_negativa, 'DD-MM-YYYY') AS "Notificación negativa",
   TO_CHAR(act.fecha_29, 'DD-MM-YYYY') AS fecha_29,
   TO_CHAR(act.fecha_2, 'DD-MM-YYYY') AS fecha_2,
   TO_CHAR(act.fecha_381, 'DD-MM-YYYY') AS fecha_381,
   TO_CHAR(act.fecha_339, 'DD-MM-YYYY') AS fecha_339,
   TO_CHAR(act.fecha_340, 'DD-MM-YYYY') AS fecha_340,
   TO_CHAR(act.fecha_382, 'DD-MM-YYYY') AS fecha_382,
   TO_CHAR(act.fecha_notificacion_positiva, 'DD-MM-YYYY') AS "Notificación positiva",
   TO_CHAR(act.fecha_630, 'DD-MM-YYYY') AS fecha_630,
   TO_CHAR(act.fecha_413, 'DD-MM-YYYY') AS fecha_413,
   TO_CHAR(act.fecha_149, 'DD-MM-YYYY') AS fecha_149,
   TO_CHAR(act.fecha_150, 'DD-MM-YYYY') AS fecha_150,
   TO_CHAR(act.fecha_311, 'DD-MM-YYYY') AS fecha_311,
   TO_CHAR(act.fecha_313, 'DD-MM-YYYY') AS fecha_313,
   TO_CHAR(act.fecha_embargo_positivo, 'DD-MM-YYYY') AS "Embargo positivo",
   TO_CHAR(act.fecha_embargo_retiro_no_vivir, 'DD-MM-YYYY') AS "Embargo / retiro frustrado por no vivir",
   TO_CHAR(act.fecha_430, 'DD-MM-YYYY') AS fecha_430,
   TO_CHAR(act.fecha_450, 'DD-MM-YYYY') AS fecha_450,
   TO_CHAR(act.fecha_451, 'DD-MM-YYYY') AS fecha_451,
   TO_CHAR(act.fecha_470, 'DD-MM-YYYY') AS fecha_470,
   TO_CHAR(act.fecha_499, 'DD-MM-YYYY') AS fecha_499,
   TO_CHAR(act.fecha_500, 'DD-MM-YYYY') AS fecha_500,
   TO_CHAR(act.fecha_603, 'DD-MM-YYYY') AS fecha_603,
   TO_CHAR(act.fecha_435, 'DD-MM-YYYY') AS fecha_435,          -- NUEVA (1435)
   TO_CHAR(act.fecha_610, 'DD-MM-YYYY') AS fecha_610,
   TO_CHAR(act.fecha_612, 'DD-MM-YYYY') AS fecha_612,
   TO_CHAR(act.fecha_668, 'DD-MM-YYYY') AS fecha_668,
   TO_CHAR(act.fecha_681, 'DD-MM-YYYY') AS fecha_681,
   TO_CHAR(act.fecha_686, 'DD-MM-YYYY') AS fecha_686,
   TO_CHAR(act.fecha_703, 'DD-MM-YYYY') AS fecha_703,
   TO_CHAR(act.fecha_708, 'DD-MM-YYYY') AS fecha_708,
   TO_CHAR(act.fecha_713, 'DD-MM-YYYY') AS fecha_713,
   TO_CHAR(act.fecha_718, 'DD-MM-YYYY') AS fecha_718,
   TO_CHAR(act.fecha_726, 'DD-MM-YYYY') AS fecha_726,
   TO_CHAR(act.fecha_746, 'DD-MM-YYYY') AS fecha_746,
   var746.dato AS glosa_746,
   TO_CHAR(act.fecha_762, 'DD-MM-YYYY') AS fecha_762,
   TO_CHAR(act.fecha_766, 'DD-MM-YYYY') AS fecha_766,
   TO_CHAR(act.fecha_802, 'DD-MM-YYYY') AS fecha_802,
   TO_CHAR(act.fecha_803, 'DD-MM-YYYY') AS fecha_803,
   TO_CHAR(act.fecha_805_830, 'DD-MM-YYYY') AS fecha_805_830,
   TO_CHAR(act.fecha_806, 'DD-MM-YYYY') AS fecha_806,
   TO_CHAR(act.fecha_100, 'DD-MM-YYYY') AS fecha_100,          -- NUEVA (1100)
   TO_CHAR(act.fecha_45, 'DD-MM-YYYY') AS fecha_045,            -- NUEVA (1045)
   TO_CHAR(act.fecha_807, 'DD-MM-YYYY') AS fecha_807,
   TO_CHAR(act.fecha_811, 'DD-MM-YYYY') AS fecha_811,
   TO_CHAR(act.fecha_813, 'DD-MM-YYYY') AS fecha_813,
   TO_CHAR(act.fecha_embargo_retiro_sin_bienes, 'DD-MM-YYYY') AS "Embargo / retiro frustrado sin bienes",
   TO_CHAR(act.fecha_833, 'DD-MM-YYYY') AS fecha_833,
   TO_CHAR(act.fecha_837, 'DD-MM-YYYY') AS fecha_837,
   TO_CHAR(act.fecha_921, 'DD-MM-YYYY') AS fecha_921,
   TO_CHAR(act.fecha_994, 'DD-MM-YYYY') AS fecha_994,
   TO_CHAR(act.fecha_997, 'DD-MM-YYYY') AS fecha_997,
   -- ACTIVIDADES EXTRAJUDICIALES
   TO_CHAR(act.extrajudicial_700, 'DD-MM-YYYY') AS extrajudicial_700,
   TO_CHAR(act.extrajudicial_210, 'DD-MM-YYYY') AS extrajudicial_210,
   TO_CHAR(act.extrajudicial_449, 'DD-MM-YYYY') AS extrajudicial_449,
   TO_CHAR(act.extrajudicial_334, 'DD-MM-YYYY') AS extrajudicial_334,
   TO_CHAR(act.extrajudicial_330, 'DD-MM-YYYY') AS extrajudicial_330,
   TO_CHAR(act.extrajudicial_787, 'DD-MM-YYYY') AS extrajudicial_787,
   -- ÚLTIMA ACTIVIDAD
   ult.codigo_ultima_actividad,
   ult.glosa_ultima_actividad,
   TO_CHAR(ult.fecha_ultima_actividad, 'DD-MM-YYYY') AS fecha_ultima_actividad,
   -- PENÚLTIMA ACTIVIDAD
   ult.codigo_penultima_actividad,
   ult.glosa_penultima_actividad,
   TO_CHAR(ult.fecha_penultima_actividad, 'DD-MM-YYYY') AS fecha_penultima_actividad,
   -- ESTADO DE COBRANZA
   CASE
       WHEN act.codigo_estado = 1806             THEN 'Pagado'
       WHEN act.codigo_estado IN (1603, 1837)    THEN 'Rebajado / Desistido'
       WHEN act.codigo_estado = 1500             THEN 'Quiebra'
       WHEN act.codigo_estado = 1499             THEN 'Verificacion de Credito'
       WHEN act.codigo_estado IN (1802, 1807)    THEN 'No Vigente - Devuelta al cliente'
       ELSE ec.estado
   END AS estado_cobranza
FROM cobranzas.cobranza c
-- ============================================================
-- AGENCIA (determinística: la de menor agencia_id)
-- ============================================================
LEFT JOIN LATERAL (
    SELECT ca.agencia_id
    FROM cobranzas.cobranza_agencia ca
    WHERE ca.cobranza_id = c.id
    ORDER BY ca.agencia_id ASC
    LIMIT 1
) ag ON TRUE
-- ============================================================
-- EMPLEADOR
-- ============================================================
LEFT JOIN LATERAL (
    SELECT em1.id, em1.rut, em1.dv, em1.razon_social
    FROM remesas.empleador em1
    WHERE em1.rut = c.rut_empleador
      AND em1.resolucion_id = c.resolucion::text
      AND em1.remesa_id = c.remesa_id
    ORDER BY em1.id ASC
    LIMIT 1
) em ON TRUE
-- ============================================================
-- COORDINADOR POR AGENCIA Y DV
-- (agencia 29: si el DV viene vacío ya NO se asume 'K')
-- ============================================================
LEFT JOIN LATERAL (
    SELECT ac.coordinador
    FROM gui.agencia_coordinador ac
    WHERE ac.agencia_id = ag.agencia_id
      AND (
          (ag.agencia_id <> 29 AND ac.patron_dv IS NULL)
          OR
          (ag.agencia_id = 29
           AND NULLIF(UPPER(TRIM(em.dv)), '') ~ ac.patron_dv)
      )
    ORDER BY ac.coordinador ASC
    LIMIT 1
) coord ON TRUE
-- ============================================================
-- CAUSA / ROL (una sola fila por cobranza)
-- ============================================================
LEFT JOIN LATERAL (
    SELECT cr1.rit, cr1.tribunal_sp
    FROM cobranzas.cobranza_rit cr1
    WHERE cr1.cobranza_id = c.id
    ORDER BY cr1.rit, cr1.tribunal_sp
    LIMIT 1
) cr ON TRUE
-- ============================================================
-- TRIBUNAL / JUZGADO
-- ============================================================
LEFT JOIN gui.tribunal tr
   ON tr.id = cr.tribunal_sp
-- ============================================================
-- MONTO RESOLUCIÓN
-- ============================================================
LEFT JOIN LATERAL (
   SELECT SUM(d.monto) AS monto_resolucion
   FROM remesas.deuda d
   WHERE d.resolucion = c.resolucion
) de ON TRUE
-- ============================================================
-- FECHAS DE ACTIVIDADES Y CÓDIGO DE ESTADO
-- (una sola lectura de actividades por cobranza)
-- ============================================================
LEFT JOIN LATERAL (
   SELECT
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1002) AS fecha_2,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1017) AS fecha_17,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1018) AS fecha_18,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1026) AS fecha_26,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1029) AS fecha_29,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1039) AS fecha_39,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1044) AS fecha_44,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1045) AS fecha_45,    -- NUEVA
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1052) AS fecha_52,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1082) AS fecha_82,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1100) AS fecha_100,   -- NUEVA
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1114) AS fecha_114,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1142) AS fecha_142,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1144) AS fecha_144,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1149) AS fecha_149,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1150) AS fecha_150,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1171) AS fecha_171,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1172) AS fecha_172,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1173) AS fecha_173,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1197) AS fecha_197,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1205) AS fecha_205,
       MAX(a.fecha) FILTER (WHERE a.codigo_id IN (1206, 1210)) AS fecha_demanda_proveida,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1207) AS fecha_207,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1209) AS fecha_209,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1211) AS fecha_211,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1212) AS fecha_212,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1231) AS fecha_231,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1234) AS fecha_234,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1311) AS fecha_311,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1313) AS fecha_313,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1321) AS fecha_321,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1325) AS fecha_325,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1326) AS fecha_326,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1334) AS fecha_notificacion_negativa,   -- solo 334 (la 381 tiene su propia columna)
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1381) AS fecha_381,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1339) AS fecha_339,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1340) AS fecha_340,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1382) AS fecha_382,
       MAX(a.fecha) FILTER (WHERE a.codigo_id IN (1401, 1303, 1469, 1642, 1400, 1309, 1397, 1399, 1398, 1766)) AS fecha_notificacion_positiva,
       MAX(a.fecha) FILTER (WHERE a.codigo_id IN (1403, 1021, 1600, 1406)) AS fecha_embargo_positivo,
       MAX(a.fecha) FILTER (WHERE a.codigo_id IN (1404, 1415)) AS fecha_embargo_retiro_no_vivir,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1413) AS fecha_413,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1430) AS fecha_430,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1435) AS fecha_435,   -- NUEVA
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1450) AS fecha_450,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1451) AS fecha_451,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1470) AS fecha_470,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1499) AS fecha_499,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1500) AS fecha_500,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1603) AS fecha_603,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1610) AS fecha_610,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1612) AS fecha_612,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1630) AS fecha_630,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1668) AS fecha_668,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1681) AS fecha_681,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1686) AS fecha_686,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1703) AS fecha_703,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1708) AS fecha_708,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1713) AS fecha_713,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1718) AS fecha_718,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1726) AS fecha_726,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1746) AS fecha_746,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1762) AS fecha_762,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1766) AS fecha_766,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1802) AS fecha_802,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1803) AS fecha_803,
       MAX(a.fecha) FILTER (WHERE a.codigo_id IN (1805, 1830)) AS fecha_805_830,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1806) AS fecha_806,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1807) AS fecha_807,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1811) AS fecha_811,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1813) AS fecha_813,
       -- 1469 quitado de aquí: ya cuenta como notificación positiva
       MAX(a.fecha) FILTER (WHERE a.codigo_id IN (1816, 1817)) AS fecha_embargo_retiro_sin_bienes,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1833) AS fecha_833,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1837) AS fecha_837,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1921) AS fecha_921,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1994) AS fecha_994,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 1997) AS fecha_997,
       -- ACTIVIDADES EXTRAJUDICIALES
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 2700) AS extrajudicial_700,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 2210) AS extrajudicial_210,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 2449) AS extrajudicial_449,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 2334) AS extrajudicial_334,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 2330) AS extrajudicial_330,
       MAX(a.fecha) FILTER (WHERE a.codigo_id = 2787) AS extrajudicial_787,
       -- Actividad terminal más reciente (para el estado)
       (ARRAY_AGG(a.codigo_id ORDER BY a.fecha DESC NULLS LAST, a.id DESC)
           FILTER (WHERE a.codigo_id IN (1806, 1603, 1837, 1500, 1499, 1802, 1807)))[1] AS codigo_estado
   FROM actividades.actividad a
   WHERE a.cobranza_id = c.id
     AND a.deleted_at IS NULL
     AND (
           a.codigo_id BETWEEN 1000 AND 1999
        OR a.codigo_id IN (
             2700, -- Compromiso de pago
             2210, -- Incumplimiento de pago
             2449, -- Liquidación enviada
             2334, -- No contesta
             2330, -- Llamado positivo
             2787  -- Negativa de pago
           )
     )
) act ON TRUE
-- ============================================================
-- DATO VARIABLE ACTIVIDAD 173 (la más reciente)
-- ============================================================
LEFT JOIN LATERAL (
    -- Si motivo = "Otro" se muestra el texto libre de "otro";
    -- si no, el motivo con "_" cambiado por espacios.
    -- Se pone en mayúscula la primera letra.
    SELECT TRIM(REGEXP_REPLACE(UPPER(LEFT(x.d, 1)) || SUBSTRING(x.d FROM 2), '\s+', ' ', 'g')) AS dato
    FROM (
    SELECT
        COALESCE(
            CASE WHEN LOWER(TRIM(v.variables ->> 'motivo')) = 'otro'
                 THEN NULLIF(REGEXP_REPLACE(TRIM(v.variables ->> 'otro'), '^[\s,;.:-]+', ''), '')
            END,
            REPLACE(NULLIF(TRIM(v.variables ->> 'motivo'), ''), '_', ' ')
        ) AS d
    FROM actividades.actividad a
    LEFT JOIN actividades.variable v ON v.actividad_uuid = a.uuid
    WHERE a.cobranza_id = c.id
      AND a.codigo_id = 1173
      AND a.deleted_at IS NULL
      AND a.fecha IS NOT NULL
    ORDER BY a.fecha DESC, a.id DESC
    LIMIT 1
    ) x
) var173 ON TRUE
-- ============================================================
-- DESCRIPCIÓN ACTIVIDAD 746 (la más reciente): actividad.descripcion
-- ============================================================
LEFT JOIN LATERAL (
    SELECT NULLIF(TRIM(REGEXP_REPLACE(a.descripcion, '\s+', ' ', 'g')), '') AS dato
    FROM actividades.actividad a
    WHERE a.cobranza_id = c.id
      AND a.codigo_id = 1746
      AND a.deleted_at IS NULL
      AND a.fecha IS NOT NULL
    ORDER BY a.fecha DESC, a.id DESC
    LIMIT 1
) var746 ON TRUE
-- ============================================================
-- ÚLTIMA Y PENÚLTIMA ACTIVIDAD (sin fecha van al final)
-- ============================================================
LEFT JOIN LATERAL (
   SELECT
       MAX(CASE WHEN x.rn = 1 THEN x.codigo_id - 1000 END) AS codigo_ultima_actividad,
       MAX(CASE WHEN x.rn = 1 THEN x.glosa END)            AS glosa_ultima_actividad,
       MAX(CASE WHEN x.rn = 1 THEN x.fecha END)            AS fecha_ultima_actividad,
       MAX(CASE WHEN x.rn = 2 THEN x.codigo_id - 1000 END) AS codigo_penultima_actividad,
       MAX(CASE WHEN x.rn = 2 THEN x.glosa END)            AS glosa_penultima_actividad,
       MAX(CASE WHEN x.rn = 2 THEN x.fecha END)            AS fecha_penultima_actividad
   FROM (
       SELECT
           a.codigo_id,
           ac.codigo AS glosa,
           a.fecha,
           ROW_NUMBER() OVER (ORDER BY a.fecha DESC NULLS LAST, a.id DESC) AS rn
       FROM actividades.actividad a
       LEFT JOIN actividades.codigo ac ON ac.id = a.codigo_id
       WHERE a.cobranza_id = c.id
         AND a.deleted_at IS NULL
         AND a.codigo_id BETWEEN 1000 AND 1999
   ) x
   WHERE x.rn <= 2
) ult ON TRUE
-- ============================================================
-- ESTADO DE COBRANZA (una sola fila por cobranza)
-- ============================================================
LEFT JOIN LATERAL (
    SELECT ce1.estado_id
    FROM cobranzas.cobranza_estado ce1
    WHERE ce1.cobranza_id = c.id
    ORDER BY ce1.estado_id
    LIMIT 1
) ce ON TRUE
LEFT JOIN gui.estado_cobranza ec
    ON ec.id = ce.estado_id
WHERE c.producto_id = 'IPS'
  -- Cada límite es opcional por separado; fecha_fin incluye el día completo
  AND (CAST(:fecha_ini AS date) IS NULL OR c.fecha >= CAST(:fecha_ini AS date))
  AND (CAST(:fecha_fin AS date) IS NULL OR c.fecha <  CAST(:fecha_fin AS date) + 1)
ORDER BY c.id;
