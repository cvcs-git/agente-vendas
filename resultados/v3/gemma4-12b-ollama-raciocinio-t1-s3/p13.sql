SELECT
    t1.cliente,
    ROUND(t1.faturamento_q1, 2) AS faturamento_q1,
    ROUND(t2.faturamento_q2, 2) AS faturamento_q2,
    ROUND(((t2.faturamento_q2 - t1.faturamento_q1) / t1.faturamento_q1) * 100, 1) AS variacao_percentual
FROM (
    SELECT cliente, SUM(faturamento) AS faturamento_q1
    FROM itens
    WHERE mes BETWEEN '2026-01' AND '2026-03'
    GROUP BY cliente
) t1
INNER JOIN (
    SELECT cliente, SUM(faturamento) AS faturamento_q2
    FROM itens
    WHERE mes BETWEEN '2026-04' AND '2026-06'
    GROUP BY cliente
) t2 ON t1.cliente = t2.cliente
ORDER BY variacao_percentual DESC;
