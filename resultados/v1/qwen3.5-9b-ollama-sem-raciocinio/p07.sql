SELECT 
    c."Razão Social",
    AVG(julianday(p.emissao) - julianday(LAG(p.emissao) OVER (PARTITION BY p.pedido ORDER BY p.emissao))) AS "Tempo médio entre pedidos (dias)"
FROM pedidos_efetivos p
JOIN vendas v ON p.pedido = v."Venda"
GROUP BY c."Razão Social", p.pedido
ORDER BY "Tempo médio entre pedidos (dias)" ASC;
