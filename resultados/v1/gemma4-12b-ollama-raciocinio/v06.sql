```sql
SELECT COUNT(DISTINCT cliente)
FROM pedidos_efetivos
WHERE vendedor = 'A'
  AND emissao >= '2026-05-01 00:00:00'
  AND emissao <= '2026-05-31 23:59:59';
```
