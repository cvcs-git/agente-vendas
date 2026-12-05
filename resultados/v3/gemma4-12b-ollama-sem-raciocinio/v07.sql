SELECT
  ROUND(SUM(CASE WHEN vendedor = 'VENDEDOR B' THEN faturamento ELSE 0 END) / SUM(faturamento) * 100, 1) AS participacao_percentual
FROM itens
WHERE mes BETWEEN '2026-01' AND '2026-02'
