SELECT cliente, ROUND(AVG(julianday(emissao) - julianday(LAG(emissao) OVER (PARTITION BY cliente ORDER BY emissao))), 1) AS dias_medio
FROM pedidos_efetivos
GROUP BY cliente
ORDER BY dias_medio ASC
