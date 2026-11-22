SELECT SUM(v.Qnt) AS Quantidade
FROM vendas v
WHERE v.produto_base = '38'
  AND v.cor = 'vermelha'
  AND strftime('%Y-%m', v.Emissao) = '2026-04';
