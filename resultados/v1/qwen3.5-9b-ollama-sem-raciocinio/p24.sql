SELECT DISTINCT strftime('%Y-%m', "Emissão") AS mes
FROM vendas
WHERE "Razão Social" LIKE '%Delta%'
  AND "Descrição" LIKE '%dosadora%';
