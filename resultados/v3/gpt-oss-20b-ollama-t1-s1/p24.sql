SELECT DISTINCT mes
FROM itens
WHERE tipo = 'venda'
  AND mes LIKE '2026-%'
  AND (cliente_busca LIKE '%delta%' OR nome_fantasia_busca LIKE '%delta%')
  AND categoria = 'DOSADORA'
ORDER BY mes;
