SELECT "Descrição", SUM("Qnt") AS total_unidades
FROM vendas
WHERE "Nota" != 'NFe 2217'
GROUP BY "#"
ORDER BY total_unidades DESC
LIMIT 1;
