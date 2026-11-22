```sql
SELECT COUNT(*)
FROM pedidos_efetivos
WHERE (cliente LIKE '%lambda%' OR cliente LIKE '%Lambda%')
  AND emissao >= '2026-08-01 00:00:00'
  AND emissao <= '2026-08-31 23:59:59';
```
