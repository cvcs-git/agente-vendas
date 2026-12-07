SELECT ROUND(SUM(faturamento),2) AS gasto
FROM itens
WHERE mes = '2026-03'
  AND (cliente_busca LIKE '%delta%' OR nome_fantasia_busca LIKE '%delta%')
  AND produto_base = 'TAMPA PCO 26MM';
