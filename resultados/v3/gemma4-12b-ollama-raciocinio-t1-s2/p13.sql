SELECT
    q1.cliente,
    ROUND(q1.total_q1, 2) AS faturamento_q1,
    ROUND(q2.total_q2, 2) AS faturamento_q2,
    ROUND(((q2.total_q2 - q1.total_q1) / q1.total_q1) * 100, 1) AS variacao_percentual
FROM (
    SELECT cliente, SUM(faturamento) AS total_q1
    FROM itens
    WHERE mes BETWEEN '2026-01' AND '2026-03'
    GROUP BY cliente
) q1
JOIN (
    SELECT cliente, SUM(faturamento) AS total_q2
    FROM itens
    WHERE mes BETWEEN '2026-04' AND '2026-06'
    GROUP BY cliente
) q2 ON q1.cliente = q2.cliente
ORDER BY variacao_percentual DESC
