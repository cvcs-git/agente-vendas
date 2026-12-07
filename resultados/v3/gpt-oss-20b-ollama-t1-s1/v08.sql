WITH total AS (
    SELECT cliente, COUNT(DISTINCT nota) AS total
    FROM itens
    WHERE mes >= '2026-01' AND mes <= '2026-12'
    GROUP BY cliente
), cancel AS (
    SELECT cliente, COUNT(DISTINCT nota) AS cancel
    FROM itens
    WHERE mes >= '2026-01' AND mes <= '2026-12' AND tipo = 'cancelamento'
    GROUP BY cliente
)
SELECT
    t.cliente,
    ROUND(c.cancel * 100.0 / t.total, 1) AS pct_cancelado
FROM total t
JOIN cancel c ON t.cliente = c.cliente
ORDER BY pct_cancelado DESC
LIMIT 1;
