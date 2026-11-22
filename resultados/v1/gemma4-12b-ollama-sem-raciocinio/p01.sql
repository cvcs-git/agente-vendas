```sql
SELECT
  cliente,
  COUNT(pedido) AS total_pedidos
FROM pedidos_efetivos
WHERE strftime('%m', emissao) = strftime('%m', '2026-08-31')
GROUP BY cliente
ORDER BY total_pedidos DESC
LIMIT 1;
```
