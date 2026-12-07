SELECT
  CASE WHEN COUNT(*) > 0 THEN 1 ELSE 0 END AS fez_pedido
FROM pedidos_efetivos
WHERE mes = '2026-08'
  AND (
    cliente_busca LIKE '%lambda%'
    OR nome_fantasia_busca LIKE '%lambda%'
  );
