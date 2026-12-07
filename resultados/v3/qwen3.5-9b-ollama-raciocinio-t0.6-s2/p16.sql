SELECT mes, ROUND(SUM(faturamento), 2) AS total_faturamento
FROM itens
GROUP BY mes
ORDER BY total_faturamento DESC
LIMIT 1
