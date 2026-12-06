SELECT cliente, ROUND(AVG(faturamento), 2) AS ticket_medio
FROM pedidos_efetivos
WHERE cliente_busca LIKE '%comercial alfa%'
   OR nome_fantasia_busca LIKE '%comercial alfa%'
GROUP BY cliente
