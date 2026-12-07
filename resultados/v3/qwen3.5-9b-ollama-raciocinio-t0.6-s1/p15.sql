SELECT 
  'primeira_metade' AS periodo,
  ROUND(AVG(faturamento), 2) AS media_faturamento
FROM pedidos_efetivos
WHERE mes BETWEEN '2026-01' AND '2026-06'
UNION ALL
SELECT 
  'segunda_metade',
  ROUND(AVG(faturamento), 2)
FROM pedidos_efetivos
WHERE mes BETWEEN '2026-07' AND '2026-12'
