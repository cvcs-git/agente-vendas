SELECT DISTINCT mes 
FROM itens 
WHERE categoria = 'DOSADORA' 
  AND (cliente_busca LIKE '%delta%' OR nome_fantasia_busca LIKE '%delta%') 
  AND mes BETWEEN '2026-01' AND '2026-08'
ORDER BY mes;
