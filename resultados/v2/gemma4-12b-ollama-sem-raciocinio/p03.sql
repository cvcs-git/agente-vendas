SELECT cliente,
ROUND(SUM(faturamento), 2) AS faturamento,
ROUND((SUM(faturamento) / (SELECT SUM(faturamento) FROM itens)) * 100, 1) AS percentual_do_total
FROM itens
GROUP BY cliente
ORDER BY faturamento DESC
LIMIT 1
