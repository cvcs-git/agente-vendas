SELECT mes, ROUND(SUM(faturamento), 2) AS faturamento_total, COUNT(*) AS pedidos
FROM pedidos_efetivos
GROUP BY mes
ORDER BY faturamento_total DESC
LIMIT 1;
