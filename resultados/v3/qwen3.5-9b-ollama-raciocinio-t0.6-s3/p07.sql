WITH intervals AS (
    SELECT
        cliente,
        emissao,
        julianday(emissao) - LAG(emissao) OVER (PARTITION BY cliente ORDER BY emissao) AS diff_days
    FROM pedidos_efetivos
)
SELECT
    cliente,
    COUNT(*) AS numero_intervalos,
    ROUND(AVG(diff_days), 1) AS media_dias_entre_pedidos
FROM intervals
WHERE diff_days IS NOT NULL
GROUP BY cliente
ORDER BY media_dias_entre_pedidos ASC
