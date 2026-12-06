SELECT
ROUND((SUM(CASE WHEN vendedor = 'VENDEDOR B' THEN faturamento ELSE 0 END) * 100.0 / (SELECT SUM(faturamento) FROM itens WHERE mes IN ('2026-01', '2026-02'))), 1) AS participacao
FROM itens
WHERE mes IN ('2026-01', '2026-02')
