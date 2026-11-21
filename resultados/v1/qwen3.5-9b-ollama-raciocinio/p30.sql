WITH monthly AS (
    SELECT strftime('%Y-%m', emissao) AS mes, SUM(faturamento) AS faturamento_mensal
    FROM pedidos_efetivos
    WHERE cliente LIKE '%Beta%'
    GROUP BY mes
),
avg_faturamento AS (
    SELECT AVG(faturamento_mensal) AS media_mensal
    FROM monthly
)
SELECT mes, faturamento_mensal
FROM monthly
WHERE faturamento_mensal > (SELECT media_mensal FROM avg_faturamento);
