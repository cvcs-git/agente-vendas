WITH units AS (
    SELECT
        codigo_produto,
        SUM(CASE WHEN mes IN ('2026-01','2026-02') THEN quantidade ELSE 0 END) AS units_period1,
        SUM(CASE WHEN mes IN ('2026-03','2026-04') THEN quantidade ELSE 0 END) AS units_period2
    FROM itens
    GROUP BY codigo_produto
)
SELECT
    codigo_produto,
    ROUND(units_period2 - units_period1, 2) AS aumento_unidades
FROM units
ORDER BY aumento_unidades DESC
LIMIT 1;
