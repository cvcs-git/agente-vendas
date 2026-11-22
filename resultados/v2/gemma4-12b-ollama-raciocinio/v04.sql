SELECT cliente, COUNT(*) AS pedidos
FROM pedidos_efetivos
WHERE mes = '2026-08'
  AND (cliente LIKE '%lambda%' OR nome_fantasia LIKE '%lambda%')
GROUP BY cliente
