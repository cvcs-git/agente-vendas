SELECT AVG(Total) AS ticket_medio
FROM vendas
WHERE "Razão Social" LIKE '%Comercial Alfa%' OR "Nome Fantasia" LIKE '%Comercial Alfa%';
