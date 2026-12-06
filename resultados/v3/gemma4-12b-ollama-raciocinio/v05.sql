SELECT
cliente,
ROUND(((SUM(valor_com_impostos) - SUM(faturamento)) * 100.0 / SUM(valor_com_impostos)), 1) AS porcentagem_imposto
FROM itens
WHERE (cliente_busca LIKE '%alfa%' OR nome_fantasia_busca LIKE '%alfa%')
  AND mes LIKE '2026%'
GROUP BY cliente
