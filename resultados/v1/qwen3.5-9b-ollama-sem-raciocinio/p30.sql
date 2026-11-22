SELECT strftime('%Y-%m', Emissao) AS Mes
FROM pedidos_efetivos
WHERE cliente LIKE '%Beta%'
GROUP BY Mes
HAVING SUM(Faturamento) > (
    SELECT AVG(Faturamento)
    FROM (
        SELECT SUM(Faturamento) AS Faturamento_Mensal
        FROM pedidos_efetivos
        WHERE cliente LIKE '%Beta%'
        GROUP BY strftime('%Y-%m', Emissao)
    )
);
