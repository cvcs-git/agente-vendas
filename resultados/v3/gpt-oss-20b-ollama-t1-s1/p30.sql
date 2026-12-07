WITH mensal AS (
  SELECT mes,
         SUM(faturamento) AS faturamento
  FROM itens
  WHERE cliente_busca LIKE '%beta%' OR nome_fantasia_busca LIKE '%beta%'
  GROUP BY mes
),
media AS (
  SELECT ROUND(AVG(faturamento), 2) AS avg_faturamento
  FROM mensal
)
SELECT m.mes
FROM mensal m
CROSS JOIN media a
WHERE m.faturamento > a.avg_faturamento
ORDER BY m.mes;
