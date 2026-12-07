SELECT cliente,
ROUND(((SUM(valor_com_impostos) - SUM(faturamento)) / SUM(valor_com_impostos)) * 100, 1) AS percentual_imposto
FROM itens
WHERE (cliente_busca LIKE '%alfa%' OR nome_fantasia_busca LIKE '%alfa%')
  AND mes LIKE '2026-%'
GROUP BY cliente
