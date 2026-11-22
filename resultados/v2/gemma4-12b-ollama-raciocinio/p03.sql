SELECT
    cliente,
    ROUND(faturamento_cliente, 2) AS faturamento,
    ROUND((faturamento_cliente * 100.0 / (SELECT SUM(faturamento) FROM itens)), 1) AS percentual
FROM (
    SELECT cliente, SUM(faturamento) AS faturamento_cliente
    FROM itens
    GROUP BY cliente
)
ORDER BY faturamento_cliente DESC
LIMIT 1;
