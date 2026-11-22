```sql
SELECT
  strftime('%m', Emissão) AS Mes,
  SUM(Total) AS Faturamento
FROM vendas
WHERE Emissão >= '2026-01-01' AND Emissão <= '2026-12-31'
GROUP BY Mes
ORDER BY Mes;
```
