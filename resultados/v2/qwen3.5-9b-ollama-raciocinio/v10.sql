SELECT 
    CASE 
        WHEN strftime('%w', emissao) = 0 THEN 'Domingo'
        WHEN strftime('%w', emissao) = 1 THEN 'Segunda-feira'
        WHEN strftime('%w', emissao) = 2 THEN 'Terça-feira'
        WHEN strftime('%w', emissao) = 3 THEN 'Quarta-feira'
        WHEN strftime('%w', emissao) = 4 THEN 'Quinta-feira'
        WHEN strftime('%w', emissao) = 5 THEN 'Sexta-feira'
        WHEN strftime('%w', emissao) = 6 THEN 'Sábado'
    END AS dia_semana,
    ROUND(SUM(faturamento), 2) AS faturamento_total
FROM itens
WHERE emissao IS NOT NULL
GROUP BY strftime('%w', emissao)
ORDER BY faturamento_total DESC
LIMIT 1
