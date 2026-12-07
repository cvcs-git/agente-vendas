WITH prod_units AS (
  SELECT cliente, codigo_produto, SUM(quantidade) AS unidades
  FROM itens
  GROUP BY cliente, codigo_produto
),
ranked AS (
  SELECT p.*, RANK() OVER (PARTITION BY cliente ORDER BY unidades DESC) AS rnk
  FROM prod_units p
)
SELECT cliente, codigo_produto, unidades
FROM ranked
WHERE rnk = 1
ORDER BY cliente;
