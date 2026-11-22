```sql
SELECT
  "Razão Social",
  SUM("Total") AS faturamento_cliente,
  (SUM("Total") * 100.0 / (SELECT SUM("Total") FROM vendas)) AS percentual
FROM vendas
GROUP BY "Razão Social"
ORDER BY faturamento_cliente DESC
LIMIT 1;
```
