SELECT cliente, ROUND(COUNT(DISTINCT CASE WHEN tipo = 'cancelamento' THEN pedido END) * 100.0 / COUNT(DISTINCT pedido), 1) AS percentual_cancelado
FROM itens
WHERE mes LIKE '2026-%'
GROUP BY cliente
ORDER BY percentual_cancelado DESC
LIMIT 1;
