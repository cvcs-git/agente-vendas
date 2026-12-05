WITH canceled AS (
  SELECT cliente, COUNT(DISTINCT nota) AS canceled
  FROM itens
  WHERE tipo = 'cancelamento' AND mes LIKE '2026-%'
  GROUP BY cliente
),
total AS (
  SELECT cliente, COUNT(DISTINCT nota) AS total
  FROM (
    SELECT cliente, nota FROM pedidos_efetivos WHERE mes LIKE '2026-%'
    UNION ALL
    SELECT cliente, nota FROM itens WHERE tipo='cancelamento' AND mes LIKE '2026-%'
  ) t
  GROUP BY cliente
)
SELECT t.cliente, ROUND(c.canceled*100.0/t.total,1) AS percentual
FROM total t
JOIN canceled c ON t.cliente = c.cliente
ORDER BY percentual DESC
LIMIT 1;
