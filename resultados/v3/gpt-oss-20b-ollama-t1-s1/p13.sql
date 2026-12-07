SELECT
    q1.cliente,
    ROUND(((q2.fat - q1.fat)/NULLIF(q1.fat,0))*100,1) AS percent_change,
    CASE
        WHEN ((q2.fat - q1.fat)/NULLIF(q1.fat,0))*100 > 0 THEN 'cresceu'
        ELSE 'caiu'
    END AS status
FROM (
        SELECT cliente, SUM(faturamento) AS fat
        FROM itens
        WHERE mes BETWEEN '2026-01' AND '2026-03'
        GROUP BY cliente
     ) AS q1
JOIN (
        SELECT cliente, SUM(faturamento) AS fat
        FROM itens
        WHERE mes BETWEEN '2026-04' AND '2026-06'
        GROUP BY cliente
     ) AS q2
ON q1.cliente = q2.cliente
ORDER BY percent_change DESC;
