SELECT
  cliente,
  AVG(julianday(emissao) - julianday(prev_emissao)) AS media_dias,
  COUNT(*) AS num_intervalos
FROM (
  SELECT
    cliente,
    emissao,
    LAG(emissao) OVER (PARTITION BY cliente ORDER BY emissao) AS prev_emissao
  FROM pedidos_efetivos
)
WHERE prev_emissao IS NOT NULL
GROUP BY cliente
ORDER BY media_dias ASC
