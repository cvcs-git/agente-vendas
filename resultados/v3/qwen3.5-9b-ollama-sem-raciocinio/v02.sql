SELECT SUM(quantidade) AS unidades
FROM itens
WHERE mes = '2026-01'
  AND produto_base = 'TAMPA PCO 26MM'
GROUP BY produto_base
