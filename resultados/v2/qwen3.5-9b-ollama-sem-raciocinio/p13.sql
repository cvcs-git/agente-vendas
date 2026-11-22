SELECT 
    cliente,
    ROUND(SUM(faturamento), 2) AS faturamento_total,
    COUNT(*) AS numero_pedidos
FROM itens
WHERE mes BETWEEN '2026-04' AND '2026-09'
GROUP BY cliente
ORDER BY faturamento_total DESC;
