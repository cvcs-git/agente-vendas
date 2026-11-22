SELECT
  ROUND(media_primeira_metade, 2) AS media_primeira_metade,
  ROUND(media_segunda_metade, 2) AS media_segunda_metade,
  ROUND(((media_segunda_metade - media_primeira_metade) / media_primeira_metade) * 100, 1) AS variacao_percentual
FROM (
  SELECT
    SUM(CASE WHEN mes BETWEEN '2026-01' AND '2026-04' THEN faturamento ELSE 0 END) / 4.0 AS media_primeira_metade,
    SUM(CASE WHEN mes BETWEEN '2026-05' AND '2026-08' THEN faturamento ELSE 0 END) / 4.0 AS media_segunda_metade
  FROM itens
  WHERE mes BETWEEN '2026-01' AND '2026-08'
)
