SELECT vendedor, ROUND(SUM(faturamento) * 100 / SUM(SUM(faturamento)) OVER (), 1) AS participacao_percentual
FROM itens
WHERE mes BETWEEN '2026-07' AND '2026-08'
GROUP BY vendedor
