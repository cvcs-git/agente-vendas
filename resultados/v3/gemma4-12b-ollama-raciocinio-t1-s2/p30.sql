WITH faturamento_mensal AS (
    SELECT cliente, mes, SUM(faturamento) AS faturamento_mes
    FROM itens
    WHERE cliente_busca LIKE '%beta%' OR nome_fantasia_busca LIKE '%beta%'
    GROUP BY cliente, mes
)
SELECT cliente, mes
FROM faturamento_mensal
WHERE faturamento_mes > (
    SELECT AVG(faturamento_mes)
    FROM faturamento_mensal AS sub
    WHERE sub.cliente = faturamento_mensal.cliente
)
