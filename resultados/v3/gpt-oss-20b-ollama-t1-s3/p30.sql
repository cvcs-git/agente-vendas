WITH monthly AS (
    SELECT mes, SUM(faturamento) AS rev
    FROM itens
    WHERE cliente_busca LIKE '%beta%' OR nome_fantasia_busca LIKE '%beta%'
    GROUP BY mes
), avg_rev AS (
    SELECT AVG(rev) AS avg_monthly_rev
    FROM monthly
)
SELECT m.mes
FROM monthly m
CROSS JOIN avg_rev a
WHERE m.rev > a.avg_monthly_rev
ORDER BY m.mes;
