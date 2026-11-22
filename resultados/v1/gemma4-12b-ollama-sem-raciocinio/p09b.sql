```sql
SELECT
  "Vendedor",
  SUM("Qnt") AS volume
FROM vendas
WHERE "Emissão" BETWEEN '2026-05-01 00:00:00' AND '2026-05-31 23:59:59'
  AND "Nota" != 'NFe 2217'
GROUP BY "Vendedor"
ORDER BY volume DESC
LIMIT 1;
```
