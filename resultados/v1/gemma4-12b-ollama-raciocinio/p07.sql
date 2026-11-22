```sql
WITH OrderIntervals AS (
    SELECT
        cliente,
        julianday(emissao) - julianday(LAG(emissao) OVER (PARTITION BY cliente ORDER BY emissao)) AS diff
    FROM pedidos_efetivos
),
AverageIntervals AS (
    SELECT
        cliente,
        AVG(diff) AS avg_days
    FROM OrderIntervals
    WHERE diff IS NOT NULL
    GROUP BY cliente
)
SELECT
    cliente,
    avg_days
FROM AverageIntervals
ORDER BY avg_days ASC;
```
