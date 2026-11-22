```sql
SELECT
  ((SUM("Total NF") - SUM("Total")) / SUM("Total NF")) * 100.0
FROM vendas
WHERE ("Razão Social" LIKE '%Alfa%' OR "Nome Fantasia" LIKE '%Alfa%')
  AND "Emissão" BETWEEN '2026-01-01 00:00:00' AND '2026-12-31 23:59:59';
```
