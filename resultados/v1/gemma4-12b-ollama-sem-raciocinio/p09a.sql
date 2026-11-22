```sql
SELECT
  "Vendedor",
  SUM("Total") AS Faturamento
FROM vendas
WHERE "Emissão" BETWEEN '2026-05-01 00:00:00' AND '2026-05-31 23:59:59'
GROUP BY "Vendedor"
ORDER BY Faturamento DESC
LIMIT 1;
```
