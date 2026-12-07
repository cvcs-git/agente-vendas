SELECT cliente, COUNT(*) AS numero_pedidos, ROUND(SUM(faturamento), 2) AS faturamento
FROM pedidos_efetivos
WHERE (cliente_busca LIKE '%lambda%' OR nome_fantasia_busca LIKE '%lambda%')
  AND mes = '2026-08'
GROUP BY cliente
ORDER BY numero_pedidos DESC
