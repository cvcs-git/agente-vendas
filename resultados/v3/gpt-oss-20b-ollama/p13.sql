WITH data AS (
  SELECT
    cliente,
    SUM(CASE WHEN mes BETWEEN '2026-01' AND '2026-03' THEN faturamento END) AS q1,
    SUM(CASE WHEN mes BETWEEN '2026-04' AND '2026-06' THEN faturamento END) AS q2
  FROM itens
  WHERE mes BETWEEN '2026-01' AND '2026-06'
  GROUP BY cliente
),
calc AS (
  SELECT
    cliente,
    q1,
    q2,
    CASE
      WHEN q1 = 0 OR q1 IS NULL THEN NULL
      ELSE ((q2 - q1) / q1) * 100
    END AS pct
  FROM data
)
SELECT
  cliente,
  ROUND(pct, 1) AS percent_change,
  CASE
    WHEN pct > 0 THEN 'Cresceu'
    WHEN pct < 0 THEN 'Caiu'
    ELSE 'Estável'
  END AS status
FROM calc
WHERE pct IS NOT NULL;
