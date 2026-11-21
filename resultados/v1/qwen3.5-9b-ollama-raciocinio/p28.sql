SELECT SUM(Total) AS Faturamento
FROM vendas
WHERE Emissão >= '2026-05-01 00:00:00'
AND Emissão < '2026-06-01 00:00:00'
AND Cidade/UF LIKE '%/RN';
