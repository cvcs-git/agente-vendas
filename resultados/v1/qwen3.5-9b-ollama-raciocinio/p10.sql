SELECT COUNT(DISTINCT cliente) 
FROM pedidos_efetivos 
WHERE emissao >= '2026-06-01' AND emissao < '2026-07-01';
