SELECT DISTINCT strftime('%m', emissao) AS mes
FROM pedidos_efetivos
WHERE cliente LIKE '%Delta%'
  AND emissao >= '2026-01-01'
  AND emissao <= '2026-12-31'
  AND nota LIKE '%dosadora%';
