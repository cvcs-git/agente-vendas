SELECT mes, ROUND(SUM(faturamento), 2) AS faturamento
FROM itens
GROUP BY mes
ORDER BY faturamento DESC
LIMIT 1;
