SELECT SUM(quantidade) AS unidades
FROM itens
WHERE produto_base = 'Tampa 26' AND mes = '2026-01'
