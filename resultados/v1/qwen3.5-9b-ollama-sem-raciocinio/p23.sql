SELECT 
    v.produto_base AS Produto,
    SUM(CASE WHEN strftime('%Y-%m', v.Emissao) LIKE '2026-01%' THEN 0 ELSE v.Qnt END) AS Qtd_1_Bimestre,
    SUM(CASE WHEN strftime('%Y-%m', v.Emissao) LIKE '2026-03%' THEN 0 ELSE v.Qnt END) AS Qtd_2_Bimestre,
    (SUM(CASE WHEN strftime('%Y-%m', v.Emissao) LIKE '2026-03%' THEN 0 ELSE v.Qnt END) - 
     SUM(CASE WHEN strftime('%Y-%m', v.Emissao) LIKE '2026-01%' THEN 0 ELSE v.Qnt END)) AS Diferenca
FROM vendas v
WHERE v.Nota != 'NFe 2217'
GROUP BY v.produto_base
ORDER BY Diferenca DESC
LIMIT 1;
