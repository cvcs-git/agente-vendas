SELECT cliente, codigo_produto, total_unidades
FROM (
    SELECT cliente, codigo_produto, SUM(quantidade) AS total_unidades,
    ROW_NUMBER() OVER (PARTITION BY cliente ORDER BY SUM(quantidade) DESC) as ranking
    FROM itens
    GROUP BY cliente, codigo_produto
)
WHERE ranking = 1
