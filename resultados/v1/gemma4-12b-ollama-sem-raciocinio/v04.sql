SELECT COUNT(*)
FROM pedidos_efetivos
WHERE cliente LIKE '%lambda%'
  AND strftime('%m', emissao) = '08'
  AND strftime('%Y', emissao) = '2026';
