SELECT 
    CASE 
        WHEN strftime('%w', date(emissao)) = '0' THEN 'Domingo'
        WHEN strftime('%w', date(emissao)) = '1' THEN 'Segunda-feira'
        WHEN strftime('%w', date(emissao)) = '2' THEN 'Terça-feira'
        WHEN strftime('%w', date(emissao)) = '3' THEN 'Quarta-feira'
        WHEN strftime('%w', date(emissao)) = '4' THEN 'Quinta-feira'
        WHEN strftime('%w', date(emissao)) = '5' THEN 'Sexta-feira'
        WHEN strftime('%w', date(emissao)) = '6' THEN 'Sábado'
    END AS dia_semana,
    ROUND(SUM(faturamento), 2) AS faturamento_total
FROM itens
GROUP BY dia_semana
ORDER BY faturamento_total DESC
