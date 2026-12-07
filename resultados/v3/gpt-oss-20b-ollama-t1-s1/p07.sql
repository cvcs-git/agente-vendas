SELECT cliente,
       ROUND(AVG(julianday(emissao) - julianday(prev_emissao)), 1) AS avg_days,
       COUNT(*) AS intervals
FROM (
    SELECT cliente,
           emissao,
           LAG(emissao) OVER (PARTITION BY cliente ORDER BY emissao) AS prev_emissao
    FROM pedidos_efetivos
) AS sub
WHERE prev_emissao IS NOT NULL
GROUP BY cliente
ORDER BY avg_days ASC;
