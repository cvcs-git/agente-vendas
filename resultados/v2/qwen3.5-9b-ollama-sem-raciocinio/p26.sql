SELECT codigo_produto, descricao, SUM(quantidade) AS unidades_vendidas, ROUND(SUM(faturamento), 2) AS faturamento
FROM itens
GROUP BY codigo_produto
ORDER BY unidades_vendidas DESC
LIMIT 1
