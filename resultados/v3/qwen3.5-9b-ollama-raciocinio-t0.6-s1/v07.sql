SELECT ROUND(100.0 * SUM(faturamento) / (SELECT SUM(faturamento) FROM pedidos_efetivos WHERE mes BETWEEN '2026-01' AND '2026-02'), 2) AS participacao_percentual, ROUND(SUM(faturamento), 2) AS faturamento_vendedor_b
FROM pedidos_efetivos
WHERE vendedor = 'VENDEDOR B'
  AND mes BETWEEN '2026-01' AND '2026-02'
