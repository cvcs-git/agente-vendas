SELECT 
    i.cliente,
    i.codigo_produto AS produto,
    SUM(i.quantidade) AS unidades_vendidas
FROM itens i
GROUP BY i.cliente, i.codigo_produto
ORDER BY unidades_vendidas DESC;
