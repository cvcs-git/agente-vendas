SELECT cliente, MAX(emissao)
FROM itens
WHERE tipo = 'cancelamento'
  AND (cliente_busca LIKE '%atacado omega%' OR nome_fantasia_busca LIKE '%atacado omega%')
GROUP BY cliente
