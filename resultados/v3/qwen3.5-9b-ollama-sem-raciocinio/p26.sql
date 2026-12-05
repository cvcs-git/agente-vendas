SELECT codigo_produto, SUM(quantidade) AS unidades_vendidas
FROM itens
GROUP BY codigo_produto
ORDER BY unidades_vendidas DESC
LIMIT 1;
