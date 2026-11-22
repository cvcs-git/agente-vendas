SELECT ROUND(SUM(faturamento), 2) AS faturamento
FROM itens
WHERE produto_base = 'dosadora'
  AND cidade_uf = 'Paulista'
  AND mes = '2026-04'
