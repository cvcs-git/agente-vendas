SELECT SUM(quantidade) AS unidades
FROM itens
WHERE descricao LIKE '%tampa 38%vermelha%'
  AND mes = '2026-04'
