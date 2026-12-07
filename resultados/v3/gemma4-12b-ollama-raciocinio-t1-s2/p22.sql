SELECT cliente, ROUND(SUM(faturamento), 2) AS faturamento
FROM itens
WHERE (cliente_busca LIKE '%delta%' OR nome_fantasia_busca LIKE '%delta%')
  AND categoria = 'TAMPA'
  AND produto_base = 'TAMPA PCO 26MM'
  AND mes = '2026-03'
GROUP BY cliente
