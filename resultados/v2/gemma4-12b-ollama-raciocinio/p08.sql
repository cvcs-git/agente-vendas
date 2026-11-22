SELECT cliente, ROUND(AVG(faturamento), 2) AS ticket_medio
FROM pedidos_efetivos
WHERE cliente LIKE '%Comercial Alfa%' OR nome_fantasia LIKE '%Comercial Alfa%'
GROUP BY cliente
