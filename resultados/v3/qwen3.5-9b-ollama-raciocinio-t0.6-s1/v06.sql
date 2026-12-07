SELECT COUNT(DISTINCT cliente) AS num_clientes
FROM pedidos_efetivos
WHERE vendedor = 'VENDEDOR A'
  AND mes = '2026-05'
