SELECT SUM(v.Total) AS gasto
FROM vendas v
WHERE v."Razão Social" LIKE '%Delta%'
  AND v.produto_base = 'tampa 26'
  AND strftime('%Y-%m', v.Emissao) = '2026-03';
