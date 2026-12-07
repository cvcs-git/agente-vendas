WITH intervals AS (
  SELECT 
    cliente,
    julianday(emissao) - julianday(LAG(emissao) OVER (PARTITION BY cliente ORDER BY emissao)) AS diff_days
  FROM pedidos_efetivos
),
agg AS (
  SELECT 
    cliente,
    AVG(diff_days) AS avg_days,
    COUNT(*) AS intervals_count
  FROM intervals
  WHERE diff_days IS NOT NULL
  GROUP BY cliente
),
min_avg AS (
  SELECT MIN(avg_days) AS min_avg FROM agg
)
SELECT
  a.cliente,
  ROUND(a.avg_days,1) AS avg_days,
  a.intervals_count,
  CASE WHEN a.avg_days = (SELECT min_avg FROM min_avg) THEN 'YES' ELSE 'NO' END AS le_menos_tempo
FROM agg a;
