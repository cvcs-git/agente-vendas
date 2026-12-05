SELECT SUM(faturamento) AS faturamento
FROM itens
WHERE cliente_busca LIKE '%delta%'
  AND produto_base = 'TAMPA PCO 26MM'
  AND mes = '2026-03'
