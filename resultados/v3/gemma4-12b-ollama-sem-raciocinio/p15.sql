SELECT 
    ROUND(AVG(faturamento_mensal), 2) AS media_primeira_metade,
    ROUND(AVG(faturamento_mensal), 2) AS media_segunda_metade,
    ROUND(((AVG(faturamento_mensal) FILTER (WHERE mes <= '2026-06') - AVG(faturamento_mensal) FILTER (WHERE mes > '2026-06')) / AVG(faturamento_mensal) FILTER (WHERE mes <= '2026-06')) * 100, 1) AS variacao_percentual
FROM (
    SELECT 
        mes, 
        SUM(faturamento) AS faturamento_mensal
    FROM itens
    WHERE mes BETWEEN '2026-01' AND '2026-12'
    GROUP BY mes
) AS faturamento_mensal_agrupado
