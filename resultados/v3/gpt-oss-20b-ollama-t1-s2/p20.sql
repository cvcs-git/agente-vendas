SELECT emissao AS data_ultima_compra
FROM pedidos_efetivos
WHERE cliente_busca LIKE '%corneto%'
   OR nome_fantasia_busca LIKE '%corneto%'
ORDER BY emissao DESC
LIMIT 1;
