SELECT 
    ROUND(AVG(faturamento_primeira_metade), 2) AS media_primeira_metade,
    ROUND(AVG(faturamento_segunda_metade), 2) AS media_segunda_metade,
    ROUND(((AVG(faturamento_segunda_metade) - AVG(faturamento_primeira_metade)) / AVG(faturamento_primeira_metade)) * 100, 1) AS variacao_percentual
FROM (
    SELECT 
        SUM(CASE WHEN mes BETWEEN '2026-01' AND '2026-06' THEN faturamento ELSE 0 END) / 6.0 AS faturamento_primeira_metade,
        SUM(CASE WHEN mes BETWEEN '2026-07' AND '2026-12' THEN faturamento ELSE 0 END) / 6.0 AS faturamento_segunda_metade
    FROM pedidos_efetivos
    WHERE mes BETWEEN '2026-01' AND '2026-12'
) AS calculo_metades
