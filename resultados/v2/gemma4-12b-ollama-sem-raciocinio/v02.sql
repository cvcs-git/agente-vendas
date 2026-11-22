SELECT SUM(quantidade) AS unidades
FROM itens
WHERE descricao LIKE '%tampa 26%'
  AND mes = '2026-01'
