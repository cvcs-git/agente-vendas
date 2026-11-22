SELECT SUM(faturamento) AS faturamento_acumulado, COUNT(DISTINCT cliente) AS num_clientes_top_80
FROM (
    SELECT cliente, SUM(faturamento) AS faturamento
    FROM pedidos_efetivos
    GROUP BY cliente
    ORDER BY faturamento DESC
) AS ranking_clientes
WHERE (SELECT SUM(faturamento) FROM pedidos_efetivos) - SUM(faturamento) >= 0.8 * (SELECT SUM(faturamento) FROM pedidos_efetivos);
