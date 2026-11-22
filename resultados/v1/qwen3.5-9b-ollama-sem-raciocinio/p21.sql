SELECT strftime('%Y-%m', MAX(Emissia)) AS mes_ultima_compra
FROM vendas
WHERE Razao_Social LIKE '%Delta%'
  AND cor = 'Preta'
  AND produto_base LIKE '%tampa%';
