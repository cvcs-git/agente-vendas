SELECT mes AS ultimo_mês
FROM itens
WHERE (cliente_busca LIKE '%delta%' OR nome_fantasia_busca LIKE '%delta%')
  AND cor = 'PRETO'
ORDER BY mes DESC
LIMIT 1;
