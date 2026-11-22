```sql
SELECT cliente
FROM pedidos_efetivos
WHERE emissao >= '2026-08-01' AND emissao <= '2026-08-31 23:59:59'
GROUP BY cliente
ORDER BY COUNT(*) DESC
LIMIT 1;
```
