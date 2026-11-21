SELECT codigo_produto, ROUND(SUM(quantidade), 0) AS unidades
FROM itens
GROUP BY codigo_produto
ORDER BY unidades DESC
LIMIT 1
