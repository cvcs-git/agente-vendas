SELECT MAX("Emissão") AS "Última compra de Corneto"
FROM vendas
WHERE UPPER("Descrição") LIKE '%CORNETO%';
