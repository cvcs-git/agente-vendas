SELECT MAX(mes) AS ultimo_mes
FROM itens
WHERE (cliente_busca LIKE '%delta%' OR nome_fantasia_busca LIKE '%delta%')
  AND cor = 'PRETO'
  AND tipo = 'venda'
  AND quantidade > 0;
