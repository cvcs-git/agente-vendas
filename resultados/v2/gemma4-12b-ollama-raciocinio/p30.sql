WITH mensal_beta AS (
    SELECT mes, SUM(faturamento) AS faturamento_mes
    FROM itens
    WHERE cliente LIKE '%Beta%' OR nome_fantasia LIKE '%Beta%'
    GROUP BY mes
)
SELECT mes
FROM mensal_beta
WHERE faturamento_mes > (SELECT AVG(faturamento_mes) FROM mensal_beta)
