SELECT
    cliente,
    ROUND(AVG(dias), 2) AS media_dias_entre_pedidos,
    COUNT(*) AS numero_intervalos
FROM (
    SELECT
        cliente,
        emissao,
        julianday(emissao) - julianday(LAG(emissao) OVER (PARTITION BY cliente ORDER BY emissao)) AS dias
    FROM pedidos_efetivos
)
WHERE dias IS NOT NULL
GROUP BY cliente
ORDER BY media_dias_entre_pedidos ASC
