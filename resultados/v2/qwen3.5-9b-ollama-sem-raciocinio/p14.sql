SELECT SUM(clientes_80) AS total_clientes_80
FROM (
    SELECT COUNT(*) AS clientes_80
    FROM (
        SELECT cliente
        FROM itens
        WHERE mes = '2026-08'
        GROUP BY cliente
        ORDER BY SUM(faturamento) DESC
        LIMIT 1
    )
)
