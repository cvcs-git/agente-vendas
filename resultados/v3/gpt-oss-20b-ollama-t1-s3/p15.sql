WITH monthly AS (
  SELECT mes, SUM(faturamento) AS rev
  FROM itens
  WHERE mes BETWEEN '2026-01' AND '2026-12'
  GROUP BY mes
),
stat AS (
  SELECT
    SUM(CASE WHEN substr(mes,6,2) <= '06' THEN rev ELSE 0 END) AS first_half_total,
    SUM(CASE WHEN substr(mes,6,2) > '06' THEN rev ELSE 0 END) AS second_half_total,
    COUNT(CASE WHEN substr(mes,6,2) <= '06' THEN 1 END) AS first_half_count,
    COUNT(CASE WHEN substr(mes,6,2) > '06' THEN 1 END) AS second_half_count
  FROM monthly
)
SELECT
  ROUND(first_half_total / NULLIF(first_half_count,0), 2) AS avg_first,
  ROUND(second_half_total / NULLIF(second_half_count,0), 2) AS avg_second,
  ROUND((second_half_total / NULLIF(second_half_count,0) -
         first_half_total / NULLIF(first_half_count,0)) /
        (first_half_total / NULLIF(first_half_count,0)) * 100, 1) AS variation
FROM stat;
