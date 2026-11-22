```sql
SELECT "Descrição"
FROM vendas
WHERE "Nota" != 'NFe 2217'
  AND "Emissão" >= '2026-08-01 00:00:00'
  AND "Emissão" <= '2026-08-31 23:59:59'
GROUP BY "#", "Descrição"
ORDER BY SUM("Qnt") DESC
LIMIT 1;
```
