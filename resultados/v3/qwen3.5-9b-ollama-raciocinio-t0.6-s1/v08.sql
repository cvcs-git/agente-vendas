SELECT cliente, ROUND((COALESCE(cancelados, 0) / total) * 100, 1) AS percentual_cancelamento
FROM (
    SELECT i.cliente, COUNT(DISTINCT i.pedido) AS total
    FROM itens i
    WHERE i.mes LIKE '2026-%' AND i.tipo IN ('venda', 'cancelamento')
    GROUP BY i.cliente
) t
LEFT JOIN (
    SELECT i.cliente, COUNT(DISTINCT i.pedido) AS cancelados
    FROM itens i
    WHERE i.mes LIKE '2026-%' AND i.tipo = 'cancelamento'
    GROUP BY i.cliente
) c ON t.cliente = c.cliente
WHERE t.total > 0
ORDER BY percentual_cancelamento DESC
