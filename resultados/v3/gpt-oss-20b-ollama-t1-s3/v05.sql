SELECT ROUND((SUM(valor_com_impostos)-SUM(faturamento))*100.0/SUM(valor_com_impostos), 2) AS porcentagem_imposto
FROM itens
WHERE (cliente_busca LIKE '%alfa%' OR nome_fantasia_busca LIKE '%alfa%')
  AND mes BETWEEN '2026-01' AND '2026-12';
