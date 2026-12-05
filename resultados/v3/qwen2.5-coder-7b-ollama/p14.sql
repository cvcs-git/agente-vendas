SELECT SUM(faturamento) AS faturamento_acumulado, cliente
FROM itens
GROUP BY cliente
ORDER BY faturamento DESC
LIMIT 1
