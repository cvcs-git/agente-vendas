SELECT SUM("Total") AS Faturamento
FROM "vendas"
WHERE "Emissão" >= '2026-07-01 00:00:00' AND "Emissão" < '2026-08-01 00:00:00';
