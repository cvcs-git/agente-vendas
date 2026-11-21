SELECT DISTINCT strftime('%Y-%m', vendas."Emissão") AS mes
FROM vendas
WHERE (LOWER(vendas."Razão Social") LIKE '%delta%' OR LOWER(vendas."Nome Fantasia") LIKE '%delta%')
   AND vendas."Qnt" > 0
   AND (LOWER(vendas."Descrição") LIKE '%dosadora%' OR LOWER(vendas."produto_base") LIKE '%dosadora%')
   AND strftime('%Y', vendas."Emissão") = '2026'
GROUP BY mes;
