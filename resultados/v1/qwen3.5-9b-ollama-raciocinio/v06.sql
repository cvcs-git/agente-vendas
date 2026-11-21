SELECT COUNT(DISTINCT cliente) AS num_clientes
FROM pedidos_efetivos
WHERE vendedor = 'A'
AND strftime('%Y-%m', emissao) = '2026-05';
