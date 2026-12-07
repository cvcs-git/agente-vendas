SELECT
  ROUND(m1.media, 2) AS media_primeira_metade,
  ROUND(m2.media, 2) AS media_segunda_metade,
  ROUND(((m2.media - m1.media) / m1.media) * 100.0, 1) AS variacao_percentual
FROM (
  SELECT AVG(faturamento_mensal) AS media
  FROM (
    SELECT SUM(faturamento) AS faturamento_mensal
    FROM itens
    WHERE mes BETWEEN '2026-01' AND '2026-04'
    GROUP BY mes
  )
) m1,
(
  SELECT AVG(faturamento_mensal) AS media
  FROM (
    SELECT SUM(faturamento) AS faturamento_mensal
    FROM itens
    WHERE mes BETWEEN '2026-05' AND '2026-08'
    GROUP BY mes
  )
) m2;
