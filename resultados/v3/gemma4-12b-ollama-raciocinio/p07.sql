WITH OrderHistory AS (
    SELECT
        cliente,
        emissao,
        LAG(emissao) OVER (PARTITION BY cliente ORDER BY emissao) AS prev_emissao
    FROM pedidos_efetivos
),
Intervals AS (
    SELECT
        cliente,
        julianday(emissao) - julianday(prev_emissao) AS diff
    FROM OrderHistory
    WHERE prev_emissao IS NOT NULL
)
SELECT
    cliente,
    ROUND(AVG(diff), 2) AS media_dias,
    COUNT(*) AS num_intervalos
FROM Intervals
GROUP BY cliente
ORDER BY media_dias ASC;
