SELECT SUM(quantidade) AS unidades
FROM itens
WHERE produto_base = 'FRASCO 500ML'
  AND mes = '2026-08';
