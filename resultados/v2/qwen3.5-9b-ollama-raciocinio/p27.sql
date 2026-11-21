SELECT cliente, codigo_produto, SUM(quantidade) AS total_unidades
FROM (
    SELECT 
        cliente,
        codigo_produto,
        SUM(quantidade) AS total_unidades
    FROM itens
    GROUP BY cliente, codigo_produto
)
WHERE (cliente, codigo_produto) IN (
    SELECT cliente, codigo_produto
    FROM (
        SELECT 
            cliente,
            codigo_produto,
            SUM(quantidade) AS total_unidades,
            ROW_NUMBER() OVER (PARTITION BY cliente ORDER BY SUM(quantidade) DESC) AS rn
        FROM itens
        GROUP BY cliente, codigo_produto
    )
    WHERE rn = 1
)
ORDER BY cliente;
