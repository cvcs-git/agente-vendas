SELECT ROUND(SUM(faturamento), 2) AS faturamento
FROM itens
WHERE categoria = 'DOSADORA'
  AND cidade_uf LIKE '%Paulista%'
  AND mes = '2026-04'
