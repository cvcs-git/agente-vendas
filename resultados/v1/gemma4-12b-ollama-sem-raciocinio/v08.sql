```sql
SELECT 
    "Razão Social",
    (SUM(CASE WHEN "Total" < 0 THEN 1 ELSE 0 END) * 1.0 / COUNT(*)) * 100 AS percentual_cancelado
FROM vendas
WHERE "Emissão" >= '2026-01-01 00:00:00'
GROUP BY "Razão Social"
ORDER BY percentual_cancelado DESC
LIMIT 1;
```
