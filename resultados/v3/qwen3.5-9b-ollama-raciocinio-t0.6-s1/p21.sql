SELECT mes
FROM itens
WHERE (cliente_busca LIKE '%delta%' OR nome_fantasia_busca LIKE '%delta%')
  AND categoria = 'TAMPA'
  AND cor = 'PRETO'
ORDER BY emissao DESC
LIMIT 1
