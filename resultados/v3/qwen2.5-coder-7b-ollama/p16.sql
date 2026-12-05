SELECT mes, ROUND(SUM(faturamento), 2) AS faturamento
FROM itens
WHERE mes BETWEEN '2026-01' AND '2026-12'
GROUP BY mes
ORDER BY faturamento DESC
LIMIT 1
