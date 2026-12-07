SELECT ROUND((SUM(valor_com_impostos) - SUM(faturamento)) * 100 / NULLIF(SUM(valor_com_impostos), 0), 1) AS porcentagem_imposto
FROM itens
WHERE mes LIKE '2026-%'
  AND (cliente_busca LIKE '%alfa%' OR nome_fantasia_busca LIKE '%alfa%')
