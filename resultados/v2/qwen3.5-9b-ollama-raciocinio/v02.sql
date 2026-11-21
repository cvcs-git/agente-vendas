SELECT codigo_produto, SUM(quantidade) AS unidades
FROM itens
WHERE mes = '2026-01'
  AND descricao LIKE '%tampas 26%'
GROUP BY codigo_produto
ORDER BY unidades DESC
