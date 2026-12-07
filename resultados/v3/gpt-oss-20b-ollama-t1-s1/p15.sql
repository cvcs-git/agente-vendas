WITH monthly AS (
  SELECT mes, SUM(faturamento) AS faturamento
  FROM itens
  WHERE mes BETWEEN '2026-01' AND '2026-12'
  GROUP BY mes
),
ordered AS (
  SELECT mes,
         faturamento,
         ROW_NUMBER() OVER (ORDER BY mes) AS rn,
         COUNT(*) OVER () AS total
  FROM monthly
),
first_half AS (
  SELECT ROUND(SUM(faturamento) / COUNT(*), 2) AS media
  FROM ordered
  WHERE rn <= total/2
),
second_half AS (
  SELECT ROUND(SUM(faturamento) / COUNT(*), 2) AS media
  FROM ordered
  WHERE rn > total/2
)
SELECT
  f.media AS media_primeira_metade,
  s.media AS media_segunda_metade,
  ROUND((s.media - f.media) / f.media * 100, 1) AS variacao_percentual
FROM first_half f, second_half s;
