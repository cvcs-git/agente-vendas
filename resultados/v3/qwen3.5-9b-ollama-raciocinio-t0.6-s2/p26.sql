SELECT codigo_produto, descricao, SUM(quantidade) AS unidades
FROM itens
GROUP BY codigo_produto
ORDER BY unidades DESC
LIMIT 1
