SELECT SUM(faturamento) / COUNT(pedido) AS ticket_medio
FROM pedidos_efetivos
WHERE cliente LIKE '%Comercial Alfa%' 
   OR cliente LIKE '%Comercial Alfa%' -- Caso o nome esteja no Nome Fantasia, a view já traz a Razão Social, mas a busca é abrangente.
-- Nota: A view pedidos_efetivos já filtra pedidos líquidos e consolida o faturamento.
