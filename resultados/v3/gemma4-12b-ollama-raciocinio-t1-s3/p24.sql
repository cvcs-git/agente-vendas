SELECT DISTINCT mes
FROM itens
WHERE (cliente_busca LIKE '%delta%' OR nome_fantasia_busca LIKE '%delta%')
  AND categoria = 'DOSADORA'
  AND mes LIKE '2026-%'
ORDER BY mes
