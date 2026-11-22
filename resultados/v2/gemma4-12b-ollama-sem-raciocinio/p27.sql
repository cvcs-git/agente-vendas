SELECT cliente, codigo_produto, SUM(quantidade) AS unidades
FROM itens
GROUP BY cliente, codigo_produto
ORDER BY cliente, unidades DESC
LIMIT (SELECT COUNT(DISTINCT cliente) FROM itens)
