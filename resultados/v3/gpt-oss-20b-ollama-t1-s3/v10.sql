SELECT strftime('%w', emissao) AS dia_da_semana, ROUND(SUM(faturamento), 2) AS faturamento
FROM itens
GROUP BY dia_da_semana
ORDER BY faturamento DESC
LIMIT 1;
