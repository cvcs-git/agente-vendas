SELECT SUM(ABS(quantidade)) AS unidades_devolvidas
FROM itens
WHERE tipo = 'cancelamento'
  AND mes BETWEEN '2026-01' AND '2026-12'
