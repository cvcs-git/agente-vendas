SELECT SUM(quantidade) AS unidades
FROM itens
WHERE mes = '2026-04'
  AND produto_base = 'TAMPA PCO 38MM COM LACRE'
  AND cor = 'VERMELHO'
