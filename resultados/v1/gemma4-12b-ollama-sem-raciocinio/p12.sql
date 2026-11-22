SELECT "Razão Social" AS cliente, SUM("Total NF") AS faturamento
FROM vendas
GROUP BY cliente
ORDER BY faturamento DESC
LIMIT 1;
