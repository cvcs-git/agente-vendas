SELECT ROUND(SUM(faturamento), 2) AS faturamento
FROM itens
WHERE categoria = 'DOSADORA'
  AND mes = '2026-04'
  AND cidade LIKE '%Paulista%'
