SELECT 
    v."Razão Social" AS Cliente,
    v."Descrição" AS Produto,
    SUM(v."Qnt") AS Unidades_Vendidas
FROM vendas v
WHERE v."Nota" != 'NFe 2217'
GROUP BY v."Razão Social", v."#"
ORDER BY Unidades_Vendidas DESC;
