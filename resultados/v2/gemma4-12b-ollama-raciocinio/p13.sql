SELECT
    cliente,
    SUM(CASE WHEN mes BETWEEN '2026-01' AND '2026-03' THEN faturamento ELSE 0 END) / 3.0 AS media_faturamento_q1,
    SUM(CASE WHEN mes BETWEEN '2026-04' AND '2026-06' THEN faturamento ELSE 0 END) / 3.0 AS media_faturamento_q2,
    ROUND(((SUM(CASE WHEN mes BETWEEN '2026-04' AND '2026-06' THEN faturamento ELSE 0 END) - SUM(CASE WHEN mes BETWEEN '2026-01' AND '2026-03' THEN faturamento ELSE 0 END)) * 100.0) / NULLIF(SUM(CASE WHEN mes BETWEEN '2026-01' AND '2026-03' THEN faturamento ELSE 0 END), 0), 1) AS variacao_percentual
FROM itens
WHERE mes BETWEEN '2026-01' AND '2026-06'
GROUP BY cliente
HAVING SUM(CASE WHEN mes BETWEEN '2026-01' AND '2026-03' THEN faturamento ELSE 0 END) > 0
