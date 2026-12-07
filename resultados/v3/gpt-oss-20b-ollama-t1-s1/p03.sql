WITH total AS (
    SELECT SUM(faturamento) AS total_fat
    FROM itens
),
max_cliente AS (
    SELECT cliente, SUM(faturamento) AS fat
    FROM itens
    GROUP BY cliente
    ORDER BY fat DESC
    LIMIT 1
)
SELECT
    max_cliente.cliente,
    ROUND(100.0 * max_cliente.fat / total.total_fat, 1) AS percentual
FROM max_cliente, total;
