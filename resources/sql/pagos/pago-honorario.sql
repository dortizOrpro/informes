WITH comprobantes_pago AS (
    SELECT
        c.pago_id,
        COUNT(*) AS cantidad_comprobantes
    FROM recaudacion.comprobante c
    GROUP BY c.pago_id
),
base AS (
    SELECT
        c.id AS comprobante,
        c.pago_id,
        p.fecha AS fecha_pago,
        co.resolucion,
        concat(e.rut, '-', e.dv) AS "Rut Deudor",
        e.razon_social AS "Deudor",
        CASE
            WHEN COALESCE((pre.calculos->'calculos'->>'honorarios')::numeric, 0) <= 0
                THEN 0
            WHEN cp.cantidad_comprobantes = 1
                THEN COALESCE((pre.calculos->'calculos'->>'honorarios')::numeric, 0)
            ELSE COALESCE(c.honorarios, 0)
        END AS honorarios_sin_iva,
        ROUND(COALESCE(c.apago, 0), 0) AS "Rendido",
        ROUND(
		    COALESCE(p.calculos->>'gastos', '0')::numeric
		    / NULLIF(cp.cantidad_comprobantes, 0),
		    0
		) AS gastos,
        ROW_NUMBER() OVER (
            PARTITION BY c.id
            ORDER BY d.id
        ) AS rn

    FROM recaudacion.comprobante c
    JOIN recaudacion.pago p
        ON c.pago_id = p.id
    JOIN recaudacion.preingreso pre
        ON p.preingreso_id = pre."uuid"
    JOIN comprobantes_pago cp
        ON cp.pago_id = p.id
    JOIN recaudacion.preingreso_detalle pd
        ON pd.preingreso_id = pre."uuid"
    JOIN remesas.deuda d
        ON pd.deuda_id = d.id
    JOIN cobranzas.cobranza co
    	ON co.id = c.cobranza_id
    JOIN LATERAL (
        SELECT e.rut, e.dv, e.razon_social
        FROM remesas.empleador e
        WHERE e.rut = d.rut_empleador
          AND e.remesa_id = d.remesa_id
        ORDER BY e.id
        LIMIT 1
    ) e ON true
    where p.fecha_contable is not null
)
SELECT
    comprobante,
    pago_id,
    fecha_pago,
    resolucion,
    "Rut Deudor",
    "Deudor",
    ROUND(honorarios_sin_iva * 1.19) AS honorarios,
    "Rendido",
	ROUND(
	    "Rendido"
	    + honorarios_sin_iva * 1.19
	    + gastos,
	    0
	) AS "Total Pago"
FROM base
WHERE rn = 1
ORDER BY comprobante;