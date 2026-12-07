SELECT 
    cliente,
    codigo_produto AS produto
FROM (
    SELECT 
        cliente,
        codigo_produto,
        SUM(quantidade) AS total_unidades,
        ROW_NUMBER() OVER (PARTITION BY cliente ORDER BY total_unidades DESC) AS rn
    FROM itens
    GROUP BY cliente, codigo_produto
) subquery
WHERE rn = 1
