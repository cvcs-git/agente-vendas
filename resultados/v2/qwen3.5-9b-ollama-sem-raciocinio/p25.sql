SELECT COUNT(DISTINCT vendedor) AS total_vendedores
FROM itens
UNION ALL
SELECT COUNT(DISTINCT vendedor) AS total_vendedores
FROM pedidos_efetivos;
