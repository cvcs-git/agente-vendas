```sql
WITH mensal_beta AS (
  SELECT
    strftime('%Y-%m', Emissão) AS mes,
    SUM(Total) AS faturamento_mes
  FROM vendas
  WHERE "Razão Social" LIKE '%Beta%' OR "Nome Fantasia" LIKE '%Beta%'
  GROUP BY 1
),
media_beta AS (
  SELECT AVG(faturamento_mes) AS media_mensal
  FROM mensal_beta
)
SELECT mes
FROM mensal_beta, media_beta
WHERE faturamento_mes > media_mensal;
```
