```sql
SELECT DISTINCT "Razão Social"
FROM vendas
WHERE "Descrição" LIKE '%alça%'
  AND "Emissão" <= '2026-08-31 23:59:59';
```
