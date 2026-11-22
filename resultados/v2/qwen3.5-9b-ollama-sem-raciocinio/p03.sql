SELECT 
  cliente,
  ROUND(SUM(faturamento), 2) AS faturamento_cliente,
  ROUND(100.0 * SUM(faturamento) / (SELECT SUM(faturamento) FROM itens), 1) AS percentual_total
FROM itens
GROUP BY cliente
ORDER BY faturamento_cliente DESC
LIMIT 1;
