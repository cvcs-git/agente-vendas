SELECT codigo_produto AS produto, SUM(quantidade) AS unidades
FROM itens
GROUP BY codigo_produto
ORDER BY unidades DESC
LIMIT 1;
