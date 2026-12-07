WITH faturamento_periodos AS (
    SELECT
        cliente,
        SUM(CASE WHEN mes BETWEEN '2026-01' AND '2026-03' THEN faturamento ELSE 0 END) AS fatur_q1,
        SUM(CASE WHEN mes BETWEEN '2026-04' AND '2026-06' THEN faturamento ELSE 0 END) AS fatur_q2
    FROM itens
    WHERE mes BETWEEN '2026-01' AND '2026-06'
    GROUP BY cliente
)
SELECT
    cliente,
    ROUND(fatur_q1, 2) AS faturamento_q1,
    ROUND(fatur_q2, 2) AS faturamento_q2,
    ROUND(((fatur_q2 - fatur_q1) / CAST(fatur_q1 AS REAL)) * 100, 1) AS variacao_percentual
FROM faturamento_periodos
WHERE fatur_q1 > 0
ORDER BY variacao_percentual DESC;
