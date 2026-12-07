SELECT cliente
FROM (
    SELECT cliente,
    ROUND(COUNT(CASE WHEN tipo = 'cancelamento' THEN 1 END) * 100.0 / COUNT(*), 1) AS percentual
    FROM itens
    WHERE mes LIKE '2026%'
    GROUP BY cliente
)
ORDER BY percentual DESC
LIMIT 1
