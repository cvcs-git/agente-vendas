SELECT 
    c."Razão Social" AS Cliente,
    CASE 
        WHEN c.faturamento_t1 > c.faturamento_t2 THEN 'Caiu'
        WHEN c.faturamento_t1 < c.faturamento_t2 THEN 'Cresceu'
        ELSE 'Estável'
    END AS Status,
    ROUND((c.faturamento_t2 - c.faturamento_t1) / NULLIF(c.faturamento_t1, 0) * 100, 2) AS Var_Pct
FROM (
    SELECT 
        v."Razão Social" AS "Razão Social",
        SUM(CASE WHEN strftime('%Y-%m', v."Emissão") = '2026-04' THEN v."Total" ELSE 0 END) AS faturamento_t1,
        SUM(CASE WHEN strftime('%Y-%m', v."Emissão") = '2026-07' THEN v."Total" ELSE 0 END) AS faturamento_t2
    FROM vendas v
    WHERE v."Razão Social" IS NOT NULL
      AND strftime('%Y-%m', v."Emissão") IN ('2026-04', '2026-07')
    GROUP BY v."Razão Social"
) c
ORDER BY 
    CASE WHEN (c.faturamento_t2 - c.faturamento_t1) / NULLIF(c.faturamento_t1, 0) * 100 = 0 THEN 0 ELSE (c.faturamento_t2 - c.faturamento_t1) / NULLIF(c.faturamento_t1, 0) * 100 END DESC;
