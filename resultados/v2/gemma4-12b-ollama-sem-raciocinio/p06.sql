SELECT codigo_produto
FROM itens
WHERE mes BETWEEN '2026-01' AND '2026-12'
GROUP BY codigo_produto
ORDER BY SUM(quantidade) DESC
LIMIT 1
