WITH monthly AS (
  SELECT mes, SUM(faturamento) AS total
  FROM itens
  WHERE mes LIKE '2026-%'
  GROUP BY mes
),
ordered AS (
  SELECT mes, total,
         ROW_NUMBER() OVER (ORDER BY mes) AS rn,
         COUNT(*) OVER () AS cnt
  FROM monthly
),
first_half AS (
  SELECT AVG(total) AS avg_first
  FROM ordered
  WHERE rn <= cnt/2
),
second_half AS (
  SELECT AVG(total) AS avg_second
  FROM ordered
  WHERE rn > cnt/2
)
SELECT ROUND(avg_first, 2) AS avg_first_half,
       ROUND(avg_second, 2) AS avg_second_half,
       ROUND((avg_second - avg_first)/avg_first * 100, 1) AS variation_percent
FROM first_half, second_half;
