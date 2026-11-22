SELECT cliente, COUNT(*) AS num_pedidos
FROM pedidos_efetivos
WHERE mes = '2026-08'
GROUP BY cliente
ORDER BY num_pedidos DESC
LIMIT 1;
