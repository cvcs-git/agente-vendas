SELECT ROUND(SUM(faturamento), 2) AS faturamento
FROM itens
WHERE categoria = 'DOSADORA'
  AND cidade_uf = 'PAULISTA/SP'
  AND mes = '2026-04'
