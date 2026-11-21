SELECT emissao AS ultima_compra
FROM itens
WHERE descricao LIKE '%corneto%' OR produto_base LIKE '%corneto%'
ORDER BY emissao DESC
LIMIT 1
