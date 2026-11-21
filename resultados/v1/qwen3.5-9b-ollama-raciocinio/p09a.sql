SELECT Vendedor, SUM(Total) AS Faturamento
FROM vendas
WHERE strftime('%Y-%m', Emissão) = '2026-05'
GROUP BY Vendedor
ORDER BY Faturamento DESC
LIMIT 1;
