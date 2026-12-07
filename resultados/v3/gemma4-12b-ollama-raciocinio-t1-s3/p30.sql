WITH mensal_faturamento AS (
    SELECT cliente, mes, SUM(faturamento) AS faturamento_mes
    FROM itens
    WHERE cliente_busca LIKE '%beta%' OR nome_fantasia_busca LIKE '%beta%'
    GROUP BY cliente, mes
)
SELECT m.cliente, m.mes
FROM mensal_faturamento m
JOIN (
    SELECT cliente, AVG(faturamento_mes) AS media_mensal
    FROM mensal_faturamento
    GROUP BY cliente
) avg_table ON m.cliente = avg_table.cliente
WHERE m.faturamento_mes > avg_table.media_mensal
