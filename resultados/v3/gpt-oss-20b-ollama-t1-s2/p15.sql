WITH monthly_rev AS (
  SELECT mes, SUM(faturamento) AS rev
  FROM itens
  WHERE mes LIKE '2026-%'
  GROUP BY mes
),
first_half AS (
  SELECT AVG(rev) AS avg_rev
  FROM monthly_rev
  WHERE mes BETWEEN '2026-01' AND '2026-06'
),
second_half AS (
  SELECT AVG(rev) AS avg_rev
  FROM monthly_rev
  WHERE mes BETWEEN '2026-07' AND '2026-12'
)
SELECT
  ROUND((SELECT avg_rev FROM first_half), 2) AS avg_primeira_metade,
  ROUND((SELECT avg_rev FROM second_half), 2) AS avg_segunda_metade,
  ROUND(((SELECT avg_rev FROM second_half) - (SELECT avg_rev FROM first_half)) /
        NULLIF((SELECT avg_rev FROM first_half), 0) * 100, 1) AS variacao_percentual;
