WITH mensal AS (
    SELECT mes, SUM(faturamento) AS faturamento_total
    FROM itens
    WHERE mes LIKE '2026-%'
    GROUP BY mes
),
metades AS (
    SELECT
        AVG(CASE WHEN mes IN ('2026-01', '2026-02', '2026-03', '2026-04') THEN faturamento_total END) AS media_primeira_metade,
        AVG(CASE WHEN mes IN ('2026-05', '2026-06', '2026-07', '2026-08') THEN faturamento_total END) AS media_segunda_metade
    FROM mensal
)
SELECT
    media_primeira_metade,
    media_segunda_metade,
    ROUND(((media_segunda_metade - media_primeira_metade) / media_primeira_metade) * 100, 1) AS variacao_percentual
FROM metades;
