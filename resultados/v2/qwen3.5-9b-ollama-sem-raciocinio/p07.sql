SELECT 
    cliente,
    COUNT(*) AS intervalos,
    ROUND(AVG(jornada_dias), 1) AS media_dias_entre_pedidos
FROM (
    SELECT 
        cliente,
        LAG(emissao) OVER (PARTITION BY cliente ORDER BY emissao) AS emissao_anterior,
        emissao
    FROM pedidos_efetivos
) AS subconsulta
WHERE emissao_anterior IS NOT NULL
GROUP BY cliente
ORDER BY media_dias_entre_pedidos ASC
