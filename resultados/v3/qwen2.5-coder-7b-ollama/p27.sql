SELECT cliente, produto_base, SUM(quantidade) AS unidades
FROM itens
GROUP BY cliente, produto_base
ORDER BY cliente, unidades DESC
