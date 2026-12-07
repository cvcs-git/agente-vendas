SELECT codigo_produto
FROM itens
WHERE mes = '2026-08'
GROUP BY codigo_produto
ORDER BY SUM(quantidade) DESC
LIMIT 1
