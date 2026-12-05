SELECT emissao
FROM itens
WHERE tipo = 'cancelamento'
  AND (cliente_busca LIKE '%atacado omega%' OR nome_fantasia_busca LIKE '%atacado omega%')
ORDER BY emissao DESC
LIMIT 1
