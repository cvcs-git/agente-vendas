```sql
SELECT "Descrição"
FROM vendas
WHERE "Emissão" BETWEEN '2026-01-01 00:00:00' AND '2026-12-31 23:59:59'
  AND "Nota" != 'NFe 2217'
GROUP BY "#"
ORDER BY SUM("Qnt") DESC
LIMIT 1;
```
