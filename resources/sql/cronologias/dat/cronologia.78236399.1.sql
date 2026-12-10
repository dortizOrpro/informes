-- WITH cronologia AS (
--     SELECT
--         codigo_id,
--         cronologia_id
--     FROM actividades.cronologia
--     WHERE cliente_id = 1100
-- )
-- SELECT
--     1 AS tipo_archivo,
--     lpad(c.id::text,10,'0')  AS cobranza,
--     lpad(c.rut_empleador::text,9,'0')              AS rut,
--     digito_verificador(c.rut_empleador::text)      AS digito,
--     lpad('0',3,'0')                                AS afp,
--     lpad('55',3,'0')                               AS abogado,
--     repeat('0',8)                                  AS correlativo,
--     lpad(split_part(cr.rit,'-',2),5,'0')           AS rol,
--     split_part(cr.rit,'-',3)                       AS era,
--     cr.tribunal_sp                                 AS tribunal,
--     repeat('0',4)                                  AS numero,
--     repeat('0',5)                                  AS ubicacion,
--     repeat('0',10)                                 AS relacion,
--     repeat('0',8)                                  AS demanda,
--     '01'                                           AS origen,
--     'YYYYMMDD'                                     AS fecha,
--     lpad(coalesce(c.resolucion::text,'0'),11,'0')  AS resolucion,
--     cro.cronologia_id                              AS actividad,
--     to_char(a.digitado,'YYYYMMDD')                 AS fecha_inicio,
--     to_char(a.digitado,'YYYYMMDD')                 AS fecha_termino,
--     ' '                                            AS espacios
-- FROM actividades.actividad a
-- JOIN cobranzas.cobranza c
--     ON c.id = a.cobranza_id
-- JOIN cobranzas.cobranza_rit cr
--     ON cr.cobranza_id = c.id
-- JOIN cronologia cro
--     ON cro.codigo_id = a.codigo_id
-- WHERE c.cliente = 78236399
--     AND a.digitado BETWEEN :fecha_ini AND :fecha_fin
--     AND cro.cronologia_id = 316
-- ORDER BY
--     a.cobranza_id,
--     a.digitado;



WITH cronologia AS (
    SELECT
        codigo_id,
        cronologia_id,
        glosa 
    FROM actividades.cronologia
    WHERE cliente_id = 1100
),
resoluciones AS (
    SELECT
        remesa_id,
        resolucion,
        SUM(monto) AS monto_total
    FROM remesas.resolucion
    GROUP BY
        remesa_id,
        resolucion
)
SELECT
    lpad(co.id::text, 10, '0') as codigo_corte,
    rpad(co.corte_nombre::text, 30, ' ') as corte ,
    lpad(t.id::text, 10, '0') as codigo_tribunal,
    rpad(t.tribunal, 100, ' ') as tribunal,
    lpad(r.resolucion::text, 10, '0') as codigo_resolucion,
    lpad(r.monto_total::int::text, 10, '0') as cuantia,
    split_part(cr.rit, '-', 1) AS tipo_causa,
    lpad(split_part(cr.rit, '-', 2), 10, '0') AS rol,
    split_part(cr.rit, '-', 3) AS era,
    to_char(di.fecha_recepcion, 'YYYYMMDD')  as fecha_recepcion,
    to_char(di.fecha_validacion, 'YYYYMMDD') as fecha_validacion, 
    to_char(di.fecha_demanda, 'YYYYMMDD')as fecha_causa, 
    lpad(' ', 10, '0') as correlativo_causa, 
    rpad(c2.caratulado, 100, ' ') as caratulado,
    lpad(e.rut::int::text, 8, '0') as rut_demandado,
    e.dv as dv_demandado,
    rpad(e.razon_social, 30, ' ') as nombre_demandado,
    lpad(r2.rut::int::text, 8, '0') as rut_rl, 
    r2.dv as dv_rl, 
    rpad(r2.ap_paterno, 20, ' ') as apellido_paterno_rl,
    rpad(r2.ap_materno, 20, ' ') as apellido_materno_rl, 
    rpad(r2.nombre, 30, ' ') as nombre_rl,
    lpad('8270154', 8, '0') as rut_abogado_demandante, 
    '0' as dv_abogado_demandante,
    rpad('Alamos', 20, ' ') as apellido_paterno_demandante,
    rpad('Avendaño', 20, ' ') as apellido_materno_demandante,
    rpad('Antonio Ricardo', 30, ' ') as nombre_demandante,
    rpad(' ', 20, ' ') as cuaderno,
    rpad(' ', 20, ' ') as etapa,
    rpad(cro.glosa, 100, ' ') as glosa_nomenclatura,
    to_char(a.fecha,'YYYYMMDD') as fecha_tramite,
    rpad(' ', 20, ' ') as estado_procesal,
    to_char(a.fecha,'YYYYMMDD') as fecha_estado_procesal,
    rpad(cro.glosa, 100, ' ') as glosa_nomenclatura
FROM actividades.actividad a
JOIN cobranzas.cobranza c
    ON c.id = a.cobranza_id
JOIN LATERAL (
                SELECT
                    e.rut,
                    e.dv,
                    e.razon_social
                FROM remesas.empleador e
                WHERE e.rut = c.rut_empleador
                ORDER BY e.id
                LIMIT 1
            ) e ON TRUE
JOIN resoluciones r
    ON c.resolucion = r.resolucion
    AND c.remesa_id = r.remesa_id
JOIN cobranzas.cobranza_rit cr
    ON cr.cobranza_id = c.id
JOIN cronologia cro
    ON cro.codigo_id = a.codigo_id
JOIN gui.tribunal t
    ON cr.tribunal_sp = t.id
join causas.causa c2 
	on cr.causa_id = c2.id
JOIN gui.corte co
    ON t.corte_id = co.id
join remesas.rrll r2 
	on c.rut_empleador = r2.rut_empleador 
	and c.remesa_id = r2.remesa_id 
	and c.resolucion = r2.resolucion 
JOIN paso.demandas_interpuestas di
    ON c.resolucion = di.codigo_resolucion::text
WHERE c.cliente = 78236399
ORDER BY
    a.cobranza_id,
    a.digitado;