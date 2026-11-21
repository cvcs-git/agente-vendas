SELECT MAX(Emissão) AS "Último Cancelamento"
FROM vendas
WHERE (LOWER(Razão Social) LIKE '%atacado omega%' OR LOWER(Nome Fantasia) LIKE '%atacado omega%')
  AND Total < 0;
