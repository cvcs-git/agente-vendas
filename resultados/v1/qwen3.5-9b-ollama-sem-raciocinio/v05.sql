SELECT 
    ROUND(SUM(v.Total NF) - SUM(v.Total), 2) AS valor_imposto,
    ROUND((SUM(v.Total NF) - SUM(v.Total)) / NULLIF(SUM(v.Total NF), 0) * 100, 2) AS porcentagem_imposto
FROM vendas v
WHERE v.Razão Social LIKE '%Alfa%'
    AND strftime('%Y', v.Emissão) = strftime('%Y', 'now');
