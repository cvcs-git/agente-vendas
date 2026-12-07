WITH totals AS (
    SELECT SUM(faturamento) AS total FROM itens
),
client_fats AS (
    SELECT cliente, SUM(faturamento) AS faturamento
    FROM itens
    GROUP BY cliente
)
SELECT cf.cliente,
       ROUND(cf.faturamento, 2) AS faturamento,
       ROUND(cf.faturamento / totals.total * 100, 1) AS percentual
FROM client_fats cf
CROSS JOIN totals
ORDER BY cf.faturamento DESC
LIMIT 1;
