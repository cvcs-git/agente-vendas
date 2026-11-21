SELECT COUNT(*) AS pedidos_lambda
FROM pedidos_efetivos
WHERE cliente LIKE '%lambda%'
  AND strftime('%Y-%m', emissao) = '2026-08';
