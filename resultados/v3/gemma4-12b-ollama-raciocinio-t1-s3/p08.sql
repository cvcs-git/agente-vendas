SELECT cliente, ROUND(SUM(faturamento) / COUNT(*), 2) AS ticket_medio
FROM pedidos_efetivos
WHERE cliente_busca LIKE '%comercial alfa%'
  OR nome_fantasia_busca LIKE '%comercial alfa%'
GROUP BY cliente
