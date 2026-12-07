WITH monthly AS (
    SELECT mes, SUM(faturamento) AS fatura
    FROM itens
    WHERE cliente_busca LIKE '%beta%'
    GROUP BY mes
),
avg_monthly AS (
    SELECT SUM(fatura)/COUNT(*) AS avg_fat
    FROM monthly
)
SELECT m.mes
FROM monthly m
CROSS JOIN avg_monthly a
WHERE m.fatura > a.avg_fat
ORDER BY m.mes;
