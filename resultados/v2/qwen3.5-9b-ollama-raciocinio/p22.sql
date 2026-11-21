SELECT cliente, ROUND(SUM(faturamento), 2) AS gasto
FROM itens
WHERE (cliente LIKE '%delta%' OR nome_fantasia LIKE '%delta%')
  AND descricao LIKE '%tampa 26%'
  AND mes = '2026-03'
GROUP BY cliente
ORDER BY gasto DESC
