SELECT Vendedor, SUM(Total) AS Faturamento
FROM vendas
WHERE Emissão >= '2026-05-01' AND Emissão < '2026-06-01'
GROUP BY Vendedor
ORDER BY Faturamento DESC
LIMIT 1;
