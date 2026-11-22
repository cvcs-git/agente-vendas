```sql
SELECT
  (SUM(CASE WHEN "Vendedor" = 'Vendedor B' THEN "Total" ELSE 0 END) * 100.0) /
  SUM("Total") AS Participacao
FROM vendas
WHERE "Emissão" BETWEEN '2026-01-01 00:00:00' AND '2026-03-31 23:59:59';
```
