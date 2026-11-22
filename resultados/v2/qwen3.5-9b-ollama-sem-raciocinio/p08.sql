SELECT ROUND(SUM(faturamento) / COUNT(*), 2) AS ticket_medio
FROM pedidos_efetivos
WHERE cliente LIKE '%Alfa%' OR nome_fantasia LIKE '%Alfa%'
