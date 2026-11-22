SELECT ROUND(SUM(faturamento) / SUM(CASE WHEN vendedor = 'Vendedor B' THEN faturamento ELSE 0 END), 2) AS participacao_vendedor_b
FROM itens
WHERE mes BETWEEN '2026-01' AND '2026-02';
