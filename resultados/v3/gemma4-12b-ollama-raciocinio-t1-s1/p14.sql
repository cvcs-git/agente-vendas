WITH ClientRevenue AS (
    SELECT cliente, SUM(faturamento) AS faturamento_cliente
    FROM itens
    GROUP BY cliente
),
CumulativeRevenue AS (
    SELECT faturamento_cliente,
           SUM(faturamento_cliente) OVER (ORDER BY faturamento_cliente DESC) AS cumulative_faturamento,
           ROW_NUMBER() OVER (ORDER BY faturamento_cliente DESC) AS rank_num
    FROM ClientRevenue
)
SELECT MIN(rank_num)
FROM CumulativeRevenue
WHERE cumulative_faturamento >= (SELECT SUM(faturamento_cliente) * 0.8 FROM ClientRevenue)
