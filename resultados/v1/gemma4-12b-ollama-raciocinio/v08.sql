```sql
SELECT
  "Razão Social",
  (COUNT(DISTINCT CASE WHEN "Total" < 0 THEN "Venda" END) * 100.0 / COUNT(DISTINCT "Venda")) AS percentual_cancelado
FROM vendas
WHERE "Emissão" >= '2026-01-01 00:00:00' AND "Emissão" <= '2026-12-31 23:59:59'
GROUP BY "Razão Social"
ORDER BY percentual_cancelado DESC
LIMIT 1;
```
