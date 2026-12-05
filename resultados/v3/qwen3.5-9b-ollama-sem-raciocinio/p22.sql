SELECT ROUND(SUM(itens.faturamento), 2) AS gasto
FROM itens
JOIN pedidos_efetivos ON itens.pedido = pedidos_efetivos.pedido
WHERE (itens.cliente_busca LIKE '%delta%' OR itens.nome_fantasia_busca LIKE '%delta%')
  AND itens.produto_base = 'TAMPA PCO 26MM'
  AND itens.mes = '2026-03'
