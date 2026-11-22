SELECT SUM(v.Total) AS Faturamento
FROM vendas v
WHERE v.Cidade/UF LIKE '%Paulista%'
  AND v.produto_base = 'dosadora'
  AND strftime('%Y-%m', v.Emissao) = '2026-04';
