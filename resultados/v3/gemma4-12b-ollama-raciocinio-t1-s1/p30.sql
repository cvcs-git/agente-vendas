WITH mensais AS (
    SELECT
        cliente,
        mes,
        SUM(faturamento) AS faturamento_total
    FROM itens
    WHERE cliente_busca LIKE '%beta%' OR nome_fantasia_busca LIKE '%beta%'
    GROUP BY cliente, mes
)
SELECT
    cliente,
    mes
FROM mensais m1
WHERE faturamento_total > (
    SELECT AVG(faturamento_total)
    FROM mensais m2
    WHERE m1.cliente = m2.cliente
)
