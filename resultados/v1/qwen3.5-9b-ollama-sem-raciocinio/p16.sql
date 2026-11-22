SELECT strftime('%Y-%m', Emissao) AS mes, SUM(Total) AS faturamento_total, COUNT(DISTINCT Venda) AS pedidos_liquidos
FROM vendas
WHERE Emissao >= datetime('now', '-1 year')
GROUP BY mes
ORDER BY faturamento_total DESC;
