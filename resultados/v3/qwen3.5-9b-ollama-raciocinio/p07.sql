SELECT cliente, ROUND(AVG(julianday(emissao) - julianday(emissao_anterior)), 1) AS media_dias_entre_pedidos, COUNT(*) AS numero_intervalos
FROM (
    SELECT cliente, emissao, LAG(emissao) OVER (PARTITION BY cliente ORDER BY emissao) AS emissao_anterior
    FROM pedidos_efetivos
)
WHERE emissao_anterior IS NOT NULL
GROUP BY cliente
ORDER BY media_dias_entre_pedidos ASC
