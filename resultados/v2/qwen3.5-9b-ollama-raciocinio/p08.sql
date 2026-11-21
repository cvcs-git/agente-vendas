SELECT ROUND(SUM(faturamento) / COUNT(*), 2) AS ticket_medio
FROM pedidos_efetivos
WHERE cliente LIKE '%Alfa%'
GROUP BY cliente
ORDER BY ticket_medio DESC
