```sql
WITH ClientRevenue AS (
  SELECT "Razão Social", SUM(Total) AS faturamento
  FROM vendas
  GROUP BY "Razão Social"
),
TotalRevenue AS (
  SELECT SUM(Total) AS total_faturamento FROM vendas
),
Cumulative AS (
  SELECT faturamento,
         SUM(faturamento) OVER (ORDER BY faturamento DESC) AS running_total,
         ROW_NUMBER() OVER (ORDER BY faturamento DESC) AS rank_num
  FROM ClientRevenue
)
SELECT MIN(rank_num)
FROM Cumulative
WHERE running_total >= (SELECT total_faturamento * 0.8 FROM TotalRevenue);
```
