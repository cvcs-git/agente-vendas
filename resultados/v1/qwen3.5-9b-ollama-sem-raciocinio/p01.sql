SELECT 
  p.cliente,
  COUNT(*) AS qtd_pedidos
FROM pedidos_efetivos p
WHERE strftime('%Y-%m', p.emissao) = strftime('%Y-%m', 'now')
GROUP BY p.cliente
ORDER BY qtd_pedidos DESC
LIMIT 1;
