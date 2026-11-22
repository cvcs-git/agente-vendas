```sql
SELECT
  SUM(Total) AS faturamento
FROM vendas
WHERE
  strftime('%m', Emissão) = '05'
  AND strftime('%Y', Emissão) = '2026'
  AND "Cidade/UF" LIKE '%RN%';
```
