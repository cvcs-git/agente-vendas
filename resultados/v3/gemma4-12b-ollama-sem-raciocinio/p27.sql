SELECT cliente, codigo_produto, SUM(quantidade) AS unidades
FROM (
    SELECT cliente, codigo_produto, quantidade,
    RANK() OVER (PARTITION BY cliente ORDER BY SUM(quantidade) DESC) as ranking
    FROM itens
    GROUP BY cliente, codigo_produto
)
WHERE ranking = 1
GROUP BY cliente, codigo_produto
ORDER BY cliente;
