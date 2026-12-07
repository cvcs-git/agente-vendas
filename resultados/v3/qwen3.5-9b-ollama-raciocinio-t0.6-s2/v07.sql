SELECT 
    ROUND(SUM(faturamento) * 100 / (SELECT SUM(faturamento) FROM itens WHERE mes BETWEEN '2026-01' AND '2026-02'), 2) AS participacao
FROM itens
WHERE mes BETWEEN '2026-01' AND '2026-02'
AND vendedor = 'VENDEDOR B'
