SELECT 
    cliente,
    ROUND(SUM(CASE WHEN mes BETWEEN '2026-01' AND '2026-03' THEN faturamento ELSE 0 END), 2) AS q1_faturamento,
    ROUND(SUM(CASE WHEN mes BETWEEN '2026-04' AND '2026-06' THEN faturamento ELSE 0 END), 2) AS q2_faturamento,
    ROUND(
        (SUM(CASE WHEN mes BETWEEN '2026-04' AND '2026-06' THEN faturamento ELSE 0 END) - SUM(CASE WHEN mes BETWEEN '2026-01' AND '2026-03' THEN faturamento ELSE 0 END)) / 
        NULLIF(SUM(CASE WHEN mes BETWEEN '2026-01' AND '2026-03' THEN faturamento ELSE 0 END), 0) * 100, 1
    ) AS variacao_percentual
FROM itens
GROUP BY cliente
HAVING SUM(CASE WHEN mes BETWEEN '2026-01' AND '2026-03' THEN faturamento ELSE 0 END) != 0
ORDER BY variacao_percentual DESC
