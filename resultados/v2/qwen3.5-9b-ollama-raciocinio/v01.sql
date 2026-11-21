SELECT SUM(quantidade) AS unidades
FROM itens
WHERE mes = '2026-04'
  AND descricao LIKE '%tampas 38 vermelhas%'
