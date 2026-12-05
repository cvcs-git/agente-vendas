SELECT cliente,
       ROUND(AVG(jd_diff), 1) AS avg_days,
       COUNT(*) AS intervals
FROM (
    SELECT cliente,
           julianday(emissao) - julianday(LAG(emissao) OVER (PARTITION BY cliente ORDER BY emissao)) AS jd_diff
    FROM pedidos_efetivos
) sub
WHERE jd_diff IS NOT NULL
GROUP BY cliente
ORDER BY avg_days ASC;
