SELECT 
    'Primeira metade' AS periodo,
    ROUND(AVG(faturamento), 2) AS media_faturamento
FROM (
    SELECT mes, SUM(faturamento) AS faturamento
    FROM itens
    WHERE mes LIKE '2026-%'
      AND mes <= '2026-05'
    GROUP BY mes
)
UNION ALL
SELECT 
    'Segunda metade',
    ROUND(AVG(faturamento), 2)
FROM (
    SELECT mes, SUM(faturamento) AS faturamento
    FROM itens
    WHERE mes LIKE '2026-%'
      AND mes >= '2026-06'
    GROUP BY mes
)
UNION ALL
SELECT 
    'Variação percentual',
    ROUND((AVG(faturamento) - (SELECT AVG(faturamento) FROM (SELECT mes, SUM(faturamento) AS faturamento FROM itens WHERE mes LIKE '2026-%' AND mes <= '2026-05' GROUP BY mes))) / (SELECT AVG(faturamento) FROM (SELECT mes, SUM(faturamento) AS faturamento FROM itens WHERE mes LIKE '2026-%' AND mes <= '2026-05' GROUP BY mes)) * 100, 1)
FROM dual
