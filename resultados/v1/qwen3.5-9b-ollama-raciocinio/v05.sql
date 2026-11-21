SELECT 
    CASE 
        WHEN SUM(Total NF) IS NULL THEN 'SEM DADOS: Nenhum registro encontrado para o cliente Alfa em 2026'
        ELSE (SUM(Total NF - Total) / SUM(Total NF)) * 100
    END AS porcentagem_imposto
FROM vendas
WHERE (Razão Social LIKE '%Alfa%' OR Nome Fantasia LIKE '%Alfa%')
AND strftime('%Y', Emissão) = '2026';
