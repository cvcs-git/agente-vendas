SELECT ROUND(SUM(itens.faturamento), 2) AS faturamento
FROM itens
WHERE mes = '2026-03'
  AND (itens.cliente_busca LIKE '%delta%' OR itens.nome_fantasia_busca LIKE '%delta%')
  AND itens.produto_base = 'TAMPA PCO 26MM'
