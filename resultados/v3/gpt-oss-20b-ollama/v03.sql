SELECT MAX(emissao) AS ultima_cancelamento
FROM itens
WHERE (cliente_busca LIKE '%atacado omega%' OR nome_fantasia_busca LIKE '%atacado omega%')
  AND tipo = 'cancelamento';
