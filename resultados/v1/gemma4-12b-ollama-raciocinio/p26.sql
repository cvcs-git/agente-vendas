```sql
SELECT "Descrição"
FROM vendas
WHERE "Nota" != 'NFe 2217'
GROUP BY "#", "Descrição"
ORDER BY SUM("Qnt") DESC
LIMIT 1;
```
