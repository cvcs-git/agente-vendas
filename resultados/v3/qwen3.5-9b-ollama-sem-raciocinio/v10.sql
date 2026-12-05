SELECT strftime('%w', emissao) AS dia_semana, SUM(faturamento) AS faturamento
FROM itens
GROUP BY dia_semana
ORDER BY faturamento DESC;
