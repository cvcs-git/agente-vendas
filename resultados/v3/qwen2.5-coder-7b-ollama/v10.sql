SELECT strftime('%w', emissao) AS dia_semana, SUM(faturamento) AS faturamento
FROM itens
GROUP BY strftime('%w', emissao)
ORDER BY faturamento DESC
LIMIT 1
