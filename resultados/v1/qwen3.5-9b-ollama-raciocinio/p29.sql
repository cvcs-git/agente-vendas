SELECT CASE 
  WHEN COUNT(*) = 0 THEN 'SEM DADOS: Nenhum registro encontrado para dosadora em Paulista em abril de 2026'
  ELSE SUM("Total")
END AS faturamento
FROM vendas
WHERE "produto_base" = 'Dosadora'
  AND "Cidade/UF" LIKE '%Paulista%'
  AND strftime('%Y-%m', "Emissão") = '2026-04';
