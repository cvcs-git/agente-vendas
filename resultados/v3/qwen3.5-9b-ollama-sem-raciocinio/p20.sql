SELECT MIN(emissao) AS ultima_compra
FROM itens
WHERE cliente_busca LIKE '%corneto%' OR nome_fantasia_busca LIKE '%corneto%';
