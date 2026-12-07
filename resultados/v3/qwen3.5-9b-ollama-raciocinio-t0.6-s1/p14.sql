WITH cliente_faturamento AS (
    SELECT 
        cliente,
        SUM(faturamento) AS faturamento_cliente
    FROM itens
    GROUP BY cliente
),
total AS (
    SELECT SUM(faturamento) AS total_faturamento FROM itens
),
ranking AS (
    SELECT 
        cf.cliente,
        cf.faturamento_cliente,
        t.total_faturamento,
        SUM(cf.faturamento_cliente) OVER (ORDER BY cf.faturamento_cliente DESC) AS acumulado
    FROM cliente_faturamento cf, total t
)
SELECT COUNT(cliente) AS clientes_concentracao_80
FROM ranking
WHERE acumulado >= 0.8 * total_faturamento
