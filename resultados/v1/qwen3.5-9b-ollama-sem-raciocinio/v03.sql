SELECT MAX(Emissa) AS "Último Cancelamento"
FROM vendas
WHERE Razão Social LIKE '%Atacado Omega%'
  AND Qnt < 0;
