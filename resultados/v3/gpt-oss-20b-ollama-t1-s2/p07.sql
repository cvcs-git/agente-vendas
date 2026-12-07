WITH diffs AS (
    SELECT
        cliente,
        julianday(emissao) - julianday(LAG(emissao) OVER (PARTITION BY cliente ORDER BY emissao)) AS diff
    FROM pedidos_efetivos
),
avg_per_client AS (
    SELECT
        cliente,
        ROUND(AVG(diff), 2) AS avg_interval_days,
        COUNT(diff) AS num_intervals
    FROM diffs
    WHERE diff IS NOT NULL
    GROUP BY cliente
)
SELECT cliente, avg_interval_days, num_intervals
FROM avg_per_client
ORDER BY avg_interval_days ASC, num_intervals DESC;
