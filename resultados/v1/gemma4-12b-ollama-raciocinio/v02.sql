```sql
SELECT SUM(Qnt)
FROM vendas
WHERE Descrição LIKE '%tampas 26%'
  AND Emissão >= '2026-01-01 00:00:00'
  AND Emissão <= '2026-01-31 23:59:59'
  AND Nota != 'NFe 2217';
```
