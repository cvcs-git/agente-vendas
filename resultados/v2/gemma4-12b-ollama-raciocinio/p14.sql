WITH ClientRevenue AS (
    SELECT cliente, SUM(faturamento) AS faturamento_cliente
    FROM itens
    GROUP BY cliente
),
RunningTotal AS (
    SELECT
        cliente,
        faturamento_cliente,
        SUM(faturamento_cliente) OVER (ORDER BY faturamento_cliente DESC, cliente) AS cumulative_faturamento,
        ROW_NUMBER() OVER (ORDER BY faturamento_cliente DESC, cliente) as rn
    FROM ClientRevenue
)
SELECT MIN(rn)
FROM RunningTotal
WHERE cumulative_faturamento >= (SELECT SUM(faturamento_cliente) * 0.8 FROM ClientRevenue)
