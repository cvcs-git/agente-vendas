SELECT ROUND(SUM(CASE WHEN vendedor = 'VENDEDOR B' THEN faturamento END) / NULLIF(SUM(faturamento), 0) * 100, 1) AS participacao
FROM itens
WHERE mes IN ('2026-01', '2026-02');
