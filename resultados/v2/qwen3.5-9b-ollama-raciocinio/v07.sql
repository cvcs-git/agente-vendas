SELECT 
  ROUND(
    (SUM(CASE WHEN vendedor = 'Vendedor B' THEN faturamento ELSE 0 END) / 
     SUM(faturamento)) * 100, 2
  ) AS participacao
FROM itens
WHERE mes IN ('2026-01', '2026-02')
