SELECT codigo_produto AS produto, SUM(quantidade) AS unidades
FROM itens
WHERE mes LIKE '2026-%'
GROUP BY codigo_produto
ORDER BY unidades DESC
LIMIT 1;
