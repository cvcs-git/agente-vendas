SELECT COUNT(DISTINCT codigo_produto) AS diferent_produtos
FROM itens
WHERE mes = '2026-05' AND quantidade > 0;
