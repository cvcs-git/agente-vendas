SELECT COUNT(DISTINCT "#") AS "produtos_diferentes"
FROM vendas
WHERE Emissão >= '2026-05-01' AND Emissão < '2026-06-01';
