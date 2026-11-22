SELECT ROUND(SUM(faturamento), 2) AS faturamento
FROM itens
WHERE (descricao LIKE '%dosadora%' OR produto_base LIKE '%dosadora%')
  AND cidade_uf LIKE '%Paulista%'
  AND mes = '2026-04'
