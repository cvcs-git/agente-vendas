```sql
SELECT "Descrição"
FROM vendas
WHERE "Emissão" >= '2026-08-01 00:00:00' 
  AND "Emissão" <= '2026-08-31 23:59:59'
  AND "Nota" != 'NFe 2217'
GROUP BY "#"
ORDER BY SUM("Qnt") DESC
LIMIT 1;
```
