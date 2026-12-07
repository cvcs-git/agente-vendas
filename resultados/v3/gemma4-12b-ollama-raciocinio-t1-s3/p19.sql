SELECT COUNT(DISTINCT nota) AS devolucoes
FROM itens
WHERE tipo = 'cancelamento' 
  AND mes LIKE '2026-%'
