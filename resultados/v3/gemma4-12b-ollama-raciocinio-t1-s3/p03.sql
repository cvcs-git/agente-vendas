SELECT cliente, ROUND(SUM(faturamento), 2) AS faturamento, ROUND((SUM(faturamento) * 100.0 / (SELECT SUM(faturamento) FROM itens)), 1) AS percentual_faturamento
FROM itens
GROUP BY cliente
ORDER BY SUM(faturamento) DESC
LIMIT 1;
