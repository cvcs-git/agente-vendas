```sql
SELECT "Razão Social"
FROM vendas
GROUP BY "Razão Social"
ORDER BY SUM("Total") DESC
LIMIT 1;
```
