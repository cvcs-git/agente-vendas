SELECT codigo_produto, SUM(quantidade) AS unidades
FROM itens
WHERE mes >= '2026-01' AND mes <= '2026-12'
GROUP BY codigo_produto
ORDER BY unidades DESC
LIMIT 1;
