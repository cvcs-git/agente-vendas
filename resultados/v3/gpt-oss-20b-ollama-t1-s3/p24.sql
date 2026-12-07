SELECT DISTINCT mes
FROM itens
WHERE (cliente_busca LIKE '%delta%' OR nome_fantasia_busca LIKE '%delta%')
  AND produto_base = 'DOSADORA R2 28/43'
  AND tipo = 'venda'
  AND mes LIKE '2026-%'
ORDER BY mes;
