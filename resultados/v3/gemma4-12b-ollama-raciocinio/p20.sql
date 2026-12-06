SELECT cliente, MAX(emissao) AS ultima_compra
FROM pedidos_efetivos
WHERE cliente_busca LIKE '%corneto%' OR nome_fantasia_busca LIKE '%corneto%'
GROUP BY cliente
