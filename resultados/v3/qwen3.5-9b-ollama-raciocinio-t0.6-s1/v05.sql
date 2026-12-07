SELECT cliente, ROUND(((SUM(valor_com_impostos) - SUM(faturamento)) / NULLIF(SUM(valor_com_impostos), 0)) * 100, 1) AS porcentagem_imposto
FROM itens
WHERE (cliente_busca LIKE '%alfa%' OR nome_fantasia_busca LIKE '%alfa%')
  AND mes BETWEEN '2026-01' AND '2026-08'
GROUP BY cliente
ORDER BY porcentagem_imposto DESC
