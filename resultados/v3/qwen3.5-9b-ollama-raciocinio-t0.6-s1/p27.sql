SELECT cliente, codigo_produto, ROUND(SUM(quantidade), 2) AS unidades
FROM (
    SELECT cliente, codigo_produto, quantidade
    FROM itens
    WHERE quantidade IS NOT NULL
) AS vendas
GROUP BY cliente, codigo_produto
HAVING SUM(quantidade) = (
    SELECT MAX(total_unidades)
    FROM (
        SELECT cliente, SUM(quantidade) AS total_unidades
        FROM itens
        WHERE quantidade IS NOT NULL
        GROUP BY cliente, codigo_produto
    )
    WHERE clientes.cliente = vendas.cliente
)
ORDER BY cliente
