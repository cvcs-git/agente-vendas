SELECT codigo_produto, SUM(quantidade) AS unidades
FROM itens
WHERE mes BETWEEN '2026-01' AND '2026-08'
GROUP BY codigo_produto
ORDER BY unidades DESC
LIMIT 1
