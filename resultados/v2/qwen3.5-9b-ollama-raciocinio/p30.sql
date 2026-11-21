SELECT mes, ROUND(SUM(faturamento), 2) AS faturamento_mensal
FROM itens
WHERE (cliente LIKE '%beta%' OR nome_fantasia LIKE '%beta%')
GROUP BY mes
HAVING SUM(faturamento) > (
    SELECT AVG(mes_revenue)
    FROM (
        SELECT mes, SUM(faturamento) AS mes_revenue
        FROM itens
        WHERE (cliente LIKE '%beta%' OR nome_fantasia LIKE '%beta%')
        GROUP BY mes
    )
)
ORDER BY mes;
