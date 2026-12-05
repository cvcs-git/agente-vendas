SELECT 
    cliente AS "Cliente",
    ROUND(SUM(faturamento), 2) AS faturamento_item,
    ROUND(100.0 * SUM(faturamento) / (SELECT SUM(faturamento) FROM itens), 1) AS percentual_total
FROM itens
GROUP BY cliente
ORDER BY faturamento_item DESC
LIMIT 1;
