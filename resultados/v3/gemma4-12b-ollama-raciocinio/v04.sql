SELECT COUNT(*) AS total_pedidos
FROM pedidos_efetivos
WHERE mes = '2026-08'
  AND (cliente_busca LIKE '%lambda%' OR nome_fantasia_busca LIKE '%lambda%')
