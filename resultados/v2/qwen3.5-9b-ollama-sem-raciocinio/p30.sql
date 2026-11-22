SELECT mes, ROUND(faturamento, 2) AS faturamento_mensal
FROM (
    SELECT mes, SUM(faturamento) AS faturamento
    FROM itens
    WHERE cliente LIKE '%beta%' OR nome_fantasia LIKE '%beta%'
    GROUP BY mes
) AS subquery
WHERE faturamento > (
    SELECT AVG(faturamento)
    FROM (
        SELECT mes, SUM(faturamento) AS faturamento
        FROM itens
        WHERE cliente LIKE '%beta%' OR nome_fantasia LIKE '%beta%'
        GROUP BY mes
    ) AS subquery_media
)
ORDER BY mes;
