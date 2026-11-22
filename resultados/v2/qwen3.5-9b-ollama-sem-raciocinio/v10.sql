SELECT substr(itens.emissao, 12, 2) AS dia_semana, SUM(itens.faturamento) AS faturamento
FROM itens
WHERE substr(itens.emissao, 1, 4) = '2026'
GROUP BY substr(itens.emissao, 12, 2)
ORDER BY faturamento DESC
