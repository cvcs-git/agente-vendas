SELECT SUM(ABS(quantidade)) AS unidades_devolvidas
FROM itens
WHERE tipo = 'cancelamento' AND mes LIKE '2026-%'
