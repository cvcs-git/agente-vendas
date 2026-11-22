SELECT cliente,
       AVG(dias_intervalo) AS media_dias,
       COUNT(*) AS num_intervalos
FROM (
    SELECT cliente,
           julianday(emissao) - julianday(LAG(emissao) OVER (PARTITION BY cliente ORDER BY emissao)) AS dias_intervalo
    FROM pedidos_efetivos
)
WHERE dias_intervalo IS NOT NULL
GROUP BY cliente
ORDER BY media_dias ASC
LIMIT 1;
