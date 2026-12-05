SELECT 
    cliente,
    ROUND(SUM(faturamento), 2) AS faturamento_total
FROM itens
WHERE (cliente_busca LIKE '%sao bento%' OR nome_fantasia_busca LIKE '%sao bento%')
  AND mes BETWEEN '2026-01' AND '2026-03'
GROUP BY cliente

UNION ALL

SELECT 
    cliente,
    ROUND(SUM(faturamento), 2) AS faturamento_total
FROM itens
WHERE (cliente_busca LIKE '%sao bento%' OR nome_fantasia_busca LIKE '%sao bento%')
  AND mes BETWEEN '2026-04' AND '2026-06'
GROUP BY cliente

ORDER BY faturamento_total DESC
