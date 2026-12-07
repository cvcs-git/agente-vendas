SELECT ROUND(SUM(quantidade), 0) AS unidades_vendidas
FROM itens
WHERE produto_base = 'TAMPA PCO 26MM'
  AND mes = '2026-01'
