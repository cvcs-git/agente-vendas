SELECT mes
FROM itens
WHERE (cliente_busca LIKE '%delta%' OR nome_fantasia_busca LIKE '%delta%')
  AND cor = 'PRETO'
  AND tipo = 'venda'
  AND quantidade > 0
ORDER BY mes DESC
LIMIT 1;
