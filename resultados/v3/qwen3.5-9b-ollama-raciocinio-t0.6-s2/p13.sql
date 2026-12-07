SELECT cliente, ROUND((q2_faturamento - q1_faturamento) / q1_faturamento * 100, 1) AS variacao_percentual
FROM (
    SELECT 
        cliente,
        SUM(CASE WHEN mes IN ('2026-01', '2026-02', '2026-03') THEN faturamento ELSE 0 END) AS q1_faturamento,
        SUM(CASE WHEN mes IN ('2026-04', '2026-05', '2026-06') THEN faturamento ELSE 0 END) AS q2_faturamento
    FROM pedidos_efetivos
    GROUP BY cliente
)
WHERE q1_faturamento > 0
