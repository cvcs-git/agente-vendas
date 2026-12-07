SELECT mes
FROM itens
WHERE (cliente_busca LIKE '%delta%' OR nome_fantasia_busca LIKE '%delta%')
  AND produto_base = 'TAMPA PCO 26MM'
  AND cor = 'PRETO'
ORDER BY mes DESC
LIMIT 1;
