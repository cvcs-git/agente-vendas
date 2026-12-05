SELECT 
    cliente,
    COUNT(*) AS numero_de_intervalos,
    ROUND(AVG(dias_entre_pedidos), 1) AS media_dias_entre_pedidos
FROM (
    SELECT 
        i1.cliente,
        julianday(i2.emissao) - julianday(i1.emissao) AS dias_entre_pedidos
    FROM pedidos_efetivos i1
    INNER JOIN pedidos_efetivos i2 ON i1.cliente = i2.cliente AND i1.mes < i2.mes OR (i1.mes = i2.mes AND i1.pedido < i2.pedido)
    WHERE i1.cliente IS NOT NULL
) AS intervalos
GROUP BY cliente
ORDER BY media_dias_entre_pedidos ASC;
