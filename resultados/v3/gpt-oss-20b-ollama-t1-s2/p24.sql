SELECT DISTINCT mes
FROM itens
WHERE tipo = 'venda'
  AND categoria = 'DOSADORA'
  AND (cliente_busca LIKE '%delta%' OR nome_fantasia_busca LIKE '%delta%')
  AND mes LIKE '2026-%'
ORDER BY mes;
