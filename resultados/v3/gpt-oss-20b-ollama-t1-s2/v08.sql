WITH total_orders AS (
    SELECT cliente,
           COUNT(DISTINCT nota) AS total
    FROM itens
    WHERE mes LIKE '2026-%'
    GROUP BY cliente
), canceled_orders AS (
    SELECT cliente,
           COUNT(DISTINCT nota) AS cancelados
    FROM itens
    WHERE mes LIKE '2026-%'
      AND tipo = 'cancelamento'
    GROUP BY cliente
)
SELECT co.cliente,
       ROUND(100.0 * co.cancelados / to.total, 1) AS percent_canceled
FROM canceled_orders co
JOIN total_orders to USING (cliente)
WHERE to.total > 0
ORDER BY percent_canceled DESC
LIMIT 1;
