WITH grouped AS (
  SELECT 
    "Razão Social" AS cliente,
    "#" AS produto,
    SUM("Qnt") AS total_qnt
  FROM vendas
  WHERE Nota != 'NFe 2217'
  GROUP BY "Razão Social", "#"
)
SELECT 
  cliente,
  produto,
  total_qnt
FROM (
  SELECT 
    *,
    ROW_NUMBER() OVER (PARTITION BY cliente ORDER BY total_qnt DESC) AS rn
  FROM grouped
)
WHERE rn = 1;
