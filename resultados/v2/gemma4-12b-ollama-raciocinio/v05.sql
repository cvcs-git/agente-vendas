SELECT cliente, ROUND((SUM(valor_com_impostos - faturamento) * 100.0 / SUM(valor_com_impostos)), 1) AS porcentagem_imposto
FROM itens
WHERE (cliente LIKE '%Alfa%' OR nome_fantasia LIKE '%Alfa%')
  AND mes BETWEEN '2026-01' AND '2026-12'
GROUP BY cliente
