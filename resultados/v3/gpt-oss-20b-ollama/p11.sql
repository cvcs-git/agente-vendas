SELECT COUNT(DISTINCT codigo_produto) AS produtos_diferentes
FROM itens
WHERE mes = '2026-05'
  AND quantidade > 0;
