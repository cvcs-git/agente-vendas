SELECT COALESCE(SUM(Qnt), 0) AS Quantidade
FROM vendas
WHERE produto_base = 'Tampa 26'
AND Emissão >= '2026-01-01' AND Emissão < '2026-02-01'
AND Nota != 'NFe 2217';
