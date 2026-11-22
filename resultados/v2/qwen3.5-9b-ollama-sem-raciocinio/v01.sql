SELECT SUM(quantidade) AS unidades
FROM itens
WHERE produto_base = 'Tampa 38'
  AND descricao LIKE '%vermelha%'
  AND mes = '2026-04'
  AND tipo = 'venda'
