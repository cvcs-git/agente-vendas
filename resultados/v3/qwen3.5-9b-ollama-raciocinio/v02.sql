SELECT SUM(quantidade) AS unidades
FROM itens
WHERE produto_base = 'TAMPA PCO 26MM'
  AND medida = '26MM'
  AND mes = '2026-01'
