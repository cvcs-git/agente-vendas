SELECT
cliente,
ROUND(AVG(dias_entre_pedidos), 2) AS media_dias,
COUNT(*) AS num_intervalos
FROM (
SELECT
cliente,
julianday(LEAD(emissao) OVER (PARTITION BY cliente ORDER BY emissao)) - julianday(emissao) AS dias_entre_pedidos
FROM pedidos_efetivos
)
WHERE dias_entre_pedidos IS NOT NULL
GROUP BY cliente
ORDER BY media_dias ASC
