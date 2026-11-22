SELECT SUM(quantidade) AS unidades
FROM itens
WHERE mes = '2026-01'
  AND descricao LIKE '%tampas 26%'
