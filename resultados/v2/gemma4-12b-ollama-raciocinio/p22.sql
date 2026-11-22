SELECT cliente, ROUND(SUM(faturamento), 2) AS faturamento
FROM itens
WHERE mes = '2026-03'
  AND (cliente LIKE '%Delta%' OR nome_fantasia LIKE '%Delta%')
  AND descricao LIKE '%tampa 26%'
GROUP BY cliente
