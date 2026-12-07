SELECT codigo_produto, SUM(quantidade) AS unidades_vendidas
FROM itens
WHERE mes LIKE '2026-%'
GROUP BY codigo_produto
ORDER BY unidades_vendidas DESC
LIMIT 1
