WITH client_revenue AS (
    SELECT cliente, SUM(faturamento) AS faturamento_cliente
    FROM itens
    GROUP BY cliente
),
cumulative_revenue AS (
    SELECT faturamento_cliente,
           SUM(faturamento_cliente) OVER (ORDER BY faturamento_cliente DESC) AS cumulative_faturamento,
           SUM(faturamento_cliente) OVER () AS total_faturamento
    FROM client_revenue
)
SELECT MIN(rank_pos)
FROM (
    SELECT row_number() OVER (ORDER BY faturamento_cliente DESC) AS rank_pos,
           cumulative_faturamento,
           total_faturamento
    FROM cumulative_revenue
)
WHERE cumulative_faturamento >= (0.8 * total_faturamento)
