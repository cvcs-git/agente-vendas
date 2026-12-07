WITH counts AS (
    SELECT cliente,
           COUNT(DISTINCT CASE WHEN tipo = 'venda' THEN nota END) AS total,
           COUNT(DISTINCT CASE WHEN tipo = 'cancelamento' THEN nota END) AS cancelled
    FROM itens
    WHERE mes BETWEEN '2026-01' AND '2026-12'
    GROUP BY cliente
)
SELECT cliente,
       ROUND(cancelled * 100.0 / total, 1) AS percentual_cancelados
FROM counts
WHERE total > 0
ORDER BY percentual_cancelados DESC, cliente
LIMIT 1;
