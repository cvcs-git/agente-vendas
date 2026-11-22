SELECT ROUND(SUM(itens.faturamento), 2) AS gasto
FROM itens
WHERE (itens.cliente LIKE '%Delta%' OR itens.nome_fantasia LIKE '%Delta%')
  AND itens.produto_base = 'tampa 26'
  AND itens.mes = '2026-03'
