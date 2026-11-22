SELECT 
    c.cliente,
    SUM(p.faturamento) AS faturamento_cliente,
    (SUM(p.faturamento) / (SELECT SUM(faturamento) FROM pedidos_efetivos)) * 100 AS percentual_faturamento_total
FROM pedidos_efetivos p
JOIN vendas v ON p.pedido = v.Venda
GROUP BY c.cliente
ORDER BY faturamento_cliente DESC
LIMIT 1;
