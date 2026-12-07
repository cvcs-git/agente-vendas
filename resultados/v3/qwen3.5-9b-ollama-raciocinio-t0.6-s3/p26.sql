SELECT codigo_produto AS produto, ROUND(SUM(quantidade), 2) AS unidades
FROM itens
GROUP BY codigo_produto
ORDER BY unidades DESC
LIMIT 1
