SELECT mes, ROUND(SUM(faturamento), 2) AS faturamento_mensal
FROM itens
WHERE (cliente_busca LIKE '%beta%' OR nome_fantasia_busca LIKE '%beta%')
GROUP BY mes
HAVING SUM(faturamento) > (
    SELECT AVG(mes_faturamento)
    FROM (
        SELECT mes, SUM(faturamento) AS faturamento_mensal
        FROM itens
        WHERE (cliente_busca LIKE '%beta%' OR nome_fantasia_busca LIKE '%beta%')
        GROUP BY mes
    )
)
ORDER BY mes
