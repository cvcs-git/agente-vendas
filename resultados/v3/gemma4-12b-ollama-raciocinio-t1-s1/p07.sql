SELECT
cliente,
ROUND(AVG(dias), 2) AS media_dias,
COUNT(dias) AS num_intervalos
FROM (
    SELECT
        cliente,
        julianday(emissao) - julianday(LAG(emissao) OVER (PARTITION BY cliente ORDER BY emissao)) AS dias
    FROM pedidos_efetivos
)
WHERE dias IS NOT NULL
GROUP BY cliente
ORDER BY media_dias ASC
