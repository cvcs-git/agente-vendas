SELECT SUM(quantidade) AS unidades
FROM itens
WHERE produto_base = 'TAMPA PCO 38MM COM LACRE'
  AND cor = 'VERMELHO'
  AND mes = '2026-04'
