SELECT SUM("Total") AS faturamento
FROM vendas
WHERE "Emissão" BETWEEN '2026-07-01 00:00:00' AND '2026-07-31 23:59:59';
