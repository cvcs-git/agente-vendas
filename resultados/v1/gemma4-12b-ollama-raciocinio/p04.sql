```sql
SELECT
  SUM(Qnt)
FROM vendas
WHERE
  Descrição LIKE '%FRASCO 500ML%'
  AND Emissão BETWEEN '2026-08-01 00:00:00' AND '2026-08-31 23:59:59'
  AND Nota != 'NFe 2217';
```
