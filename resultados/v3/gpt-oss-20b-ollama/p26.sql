SELECT codigo_produto, SUM(CAST(quantidade AS INTEGER)) AS unidades
FROM itens
GROUP BY codigo_produto
ORDER BY unidades DESC
LIMIT 1;
