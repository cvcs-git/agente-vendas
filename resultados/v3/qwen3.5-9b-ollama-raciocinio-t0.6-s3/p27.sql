WITH grouped AS (
    SELECT cliente, codigo_produto, SUM(quantidade) AS total_qtd
    FROM itens
    GROUP BY cliente, codigo_produto
),
ranked AS (
    SELECT cliente, codigo_produto, ROW_NUMBER() OVER (PARTITION BY cliente ORDER BY total_qtd DESC) AS rn
    FROM grouped
)
SELECT cliente, codigo_produto AS produto
FROM ranked
WHERE rn = 1
