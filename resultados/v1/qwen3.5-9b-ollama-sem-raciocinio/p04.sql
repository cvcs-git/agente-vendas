SELECT SUM(Qnt) AS Unidades
FROM vendas
WHERE produto_base = 'FRASCO 500ML'
  AND strftime('%Y-%m', Emissao) = '2026-08';
