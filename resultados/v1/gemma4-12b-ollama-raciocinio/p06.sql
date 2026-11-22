```sql
SELECT "Descrição", SUM("Qnt") AS total_unidades
FROM vendas
WHERE "Emissão" BETWEEN '2026-01-01 00:00:00' AND '2026-12-31 23:59:59'
  AND "Nota" != 'NFe 2217'
GROUP BY "#", "Descrição"
ORDER BY total_unidades DESC
LIMIT 1;
```
