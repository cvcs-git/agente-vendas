SELECT 
    'Primeira metade' AS periodo,
    ROUND(AVG(faturamento), 2) AS media_faturamento
FROM (
    SELECT mes, SUM(faturamento) AS faturamento
    FROM itens
    WHERE mes IN ('2026-01', '2026-02', '2026-03', '2026-04', '2026-05', '2026-06')
    GROUP BY mes
) AS primeira_metade

UNION ALL

SELECT 
    'Segunda metade' AS periodo,
    ROUND(AVG(faturamento), 2) AS media_faturamento
FROM (
    SELECT mes, SUM(faturamento) AS faturamento
    FROM itens
    WHERE mes IN ('2026-07', '2026-08')
    GROUP BY mes
) AS segunda_metade;
