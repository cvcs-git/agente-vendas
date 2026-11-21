WITH client_revenue AS (
    SELECT cliente, ROUND(SUM(faturamento), 2) AS faturamento
    FROM itens
    GROUP BY cliente
),
total_faturamento AS (
    SELECT ROUND(SUM(faturamento), 2) AS total FROM itens
),
ranked AS (
    SELECT 
        cliente, 
        faturamento, 
        SUM(faturamento) OVER (ORDER BY faturamento DESC) AS acumulado
    FROM client_revenue
)
SELECT COUNT(*) AS num_clientes
FROM ranked r, total_faturamento t
WHERE r.acumulado >= t.total * 0.8
