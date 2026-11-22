SELECT strftime('%m', Emissão) as mes
FROM vendas
WHERE ("Razão Social" LIKE '%Delta%' OR "Nome Fantasia" LIKE '%Delta%')
  AND "produto_base" = 'tampa'
  AND "cor" = 'preta'
ORDER BY Emissão DESC
LIMIT 1;
