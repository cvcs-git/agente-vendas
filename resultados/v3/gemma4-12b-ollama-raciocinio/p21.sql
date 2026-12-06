SELECT cliente, MAX(mes)
FROM itens
WHERE (cliente_busca LIKE '%delta%' OR nome_fantasia_busca LIKE '%delta%')
  AND categoria = 'TAMPA'
  AND cor = 'PRETO'
GROUP BY cliente
