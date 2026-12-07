SELECT cliente, COUNT(*) AS numero_pedidos
FROM pedidos_efetivos
WHERE mes = '2026-08'
GROUP BY cliente
ORDER BY numero_pedidos DESC
LIMIT 1;
