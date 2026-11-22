SELECT strftime('%w', Emissão) as dia_semana, SUM(Total) as faturamento
FROM vendas
GROUP BY dia_semana
ORDER BY faturamento DESC;
