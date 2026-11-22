SELECT ROUND(SUM(valor_com_impostos) - SUM(faturamento), 2) AS valor_imposto,
       ROUND(SUM(faturamento), 2) AS faturamento_base,
       ROUND(100.0 * (SUM(valor_com_impostos) - SUM(faturamento)) / SUM(faturamento), 1) AS porcentagem_imposto
FROM itens
WHERE cliente LIKE '%Alfa%' OR nome_fantasia LIKE '%Alfa%'
  AND mes >= '2026-01'
