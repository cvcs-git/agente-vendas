SELECT DISTINCT mes
FROM itens
WHERE (cliente_busca LIKE '%delta%' OR nome_fantasia_busca LIKE '%delta%')
  AND produto_base = 'DOSADORA R2 28/43'
  AND mes BETWEEN '2026-01' AND '2026-12'
ORDER BY mes;
