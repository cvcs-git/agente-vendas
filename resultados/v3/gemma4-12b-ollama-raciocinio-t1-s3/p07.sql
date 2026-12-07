WITH base_intervalos AS (
    SELECT
        cliente,
        JULIANDAY(emissao) - JULIANDAY(LAG(emissao) OVER (PARTITION BY cliente ORDER BY emissao)) AS dias
    FROM pedidos_efetivos
)
SELECT
    cliente,
    ROUND(AVG(dias), 2) AS media_dias,
    COUNT(dias) AS numero_intervalos
FROM base_intervalos
WHERE dias IS NOT NULL
GROUP BY cliente
ORDER BY media_dias ASC;
