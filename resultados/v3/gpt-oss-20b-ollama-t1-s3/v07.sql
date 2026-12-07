SELECT
  'VENDEDOR B' AS vendedor,
  ROUND((SUM(CASE WHEN vendedor = 'VENDEDOR B' THEN faturamento ELSE 0 END) / SUM(faturamento)) * 100, 1) AS participacao
FROM itens
WHERE mes IN ('2026-01','2026-02');
