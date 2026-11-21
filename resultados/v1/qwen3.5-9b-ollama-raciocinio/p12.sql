SELECT 
  Razão Social AS cliente,
  SUM(Total) AS faturamento_total
FROM vendas
WHERE Razão Social IS NOT NULL AND Razão Social != ''
GROUP BY Razão Social
ORDER BY faturamento_total DESC
LIMIT 1;
