WITH monthly AS (
  SELECT mes, SUM(faturamento) AS faturamento
  FROM itens
  WHERE (cliente_busca LIKE '%beta%' OR nome_fantasia_busca LIKE '%beta%')
  GROUP BY mes
),
avg_monthly AS (
  SELECT AVG(faturamento) AS avg_faturamento FROM monthly
)
SELECT mes
FROM monthly, avg_monthly
WHERE faturamento > avg_faturamento
ORDER BY mes;
