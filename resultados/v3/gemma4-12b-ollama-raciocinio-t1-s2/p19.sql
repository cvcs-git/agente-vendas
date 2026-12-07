SELECT SUM(ABS(quantidade)) AS total_devolucoes
FROM itens
WHERE tipo = 'cancelamento'
  AND mes LIKE '2026-%'
