SELECT emissao
FROM itens
WHERE (cliente_busca LIKE '%atacado omega%' OR nome_fantasia_busca LIKE '%atacado omega%')
  AND tipo = 'cancelamento'
ORDER BY emissao DESC
LIMIT 1;
