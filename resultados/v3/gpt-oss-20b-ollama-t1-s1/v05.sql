SELECT ROUND(((SUM(valor_com_impostos) - SUM(faturamento)) / SUM(valor_com_impostos)) * 100, 1) AS porcentagem_de_imposto
FROM itens
WHERE (cliente_busca LIKE '%alfa%' OR nome_fantasia_busca LIKE '%alfa%')
  AND mes BETWEEN '2026-01' AND '2026-12';
