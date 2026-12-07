SELECT codigo_produto, descricao, ROUND(SUM(faturamento), 2) AS faturamento, SUM(quantidade) AS unidades
FROM itens
GROUP BY codigo_produto
ORDER BY faturamento DESC
LIMIT 1
