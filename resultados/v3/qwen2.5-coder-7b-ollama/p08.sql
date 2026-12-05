SELECT ROUND(AVG(faturamento), 2) AS ticket_medio
FROM itens
WHERE vendedor = 'VENDEDOR A'
