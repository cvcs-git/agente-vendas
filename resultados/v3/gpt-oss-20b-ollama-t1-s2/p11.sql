SELECT COUNT(*) AS num_produtos
FROM (
  SELECT codigo_produto
  FROM itens
  WHERE mes = '2026-05'
  GROUP BY codigo_produto
  HAVING SUM(quantidade) > 0
);
