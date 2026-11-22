SELECT 
    strftime('%Y-%m', Emissao) AS Mes,
    SUM(Total) AS Faturamento_Mensal
FROM vendas
WHERE Emissao >= datetime('now', 'start of month')
  AND Emissao < datetime('now', 'start of month', '+1 month')
GROUP BY strftime('%Y-%m', Emissao)
ORDER BY Mes;
