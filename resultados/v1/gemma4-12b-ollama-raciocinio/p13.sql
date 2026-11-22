```sql
WITH q1_faturamento AS (
    SELECT "Razão Social" AS cliente, SUM("Total") AS faturamento_q1
    FROM vendas
    WHERE "Emissão" BETWEEN '2026-01-01 00:00:00' AND '2026-03-31 23:59:59'
    GROUP BY "Razão Social"
),
q2_faturamento AS (
    SELECT "Razão Social" AS cliente, SUM("Total") AS faturamento_q2
    FROM vendas
    WHERE "Emissão" BETWEEN '2026-04-01 00:00:00' AND '2026-06-30 23:59:59'
    GROUP BY "Razão Social"
)
SELECT
    q1.cliente,
    q1.faturamento_q1,
    q2.faturamento_q2,
    ((q2.faturamento_q2 - q1.faturamento_q1) / q1.faturamento_q1) * 100 AS percentual_crescimento
FROM q1_faturamento q1
INNER JOIN q2_faturamento q2 ON q1.cliente = q2.cliente
ORDER BY percentual_crescimento DESC;
```
