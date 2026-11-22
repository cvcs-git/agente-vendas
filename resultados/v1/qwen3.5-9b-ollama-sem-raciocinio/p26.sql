SELECT "#", "Descrição", SUM("Qnt") AS "Unidades Vendidas", SUM("Total") AS "Faturamento"
FROM vendas
WHERE "Nota" != 'NFe 2217'
GROUP BY "#"
ORDER BY "Unidades Vendidas" DESC
LIMIT 1;
