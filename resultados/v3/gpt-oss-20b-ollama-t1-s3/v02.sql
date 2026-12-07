SELECT SUM(quantidade) AS unidades
FROM itens
WHERE product_base = 'TAMPA PCO 26MM'
  AND mes = '2026-01';
