SELECT SUM(faturamento) AS faturamento
FROM itens
WHERE mes = '2026-04'
  AND cliente_busca LIKE '%paulista%'
  AND produto_base = 'DOSADORA R2 28/43'
