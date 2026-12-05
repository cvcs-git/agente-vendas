SELECT 
    i.cliente,
    i.codigo_produto AS produto,
    SUM(i.quantidade) AS unidades_vendidas
FROM itens i
WHERE i.tipo = 'venda'
GROUP BY i.cliente, i.codigo_produto
ORDER BY unidades_vendidas DESC;
