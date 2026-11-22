SELECT strftime('%w', Emissao) AS DiaSemana, SUM(Total) AS FaturamentoTotal
FROM vendas
WHERE Emissao IS NOT NULL
GROUP BY strftime('%w', Emissao)
ORDER BY FaturamentoTotal DESC;
