SELECT 
  cliente,
  ROUND(AVG(julianday(emissao) - julianday(LAG(emissao) OVER (PARTITION BY cliente ORDER BY emissao))), 2) AS media_dias_entre_pedidos
FROM (
  SELECT 
    cliente,
    emissao,
    LAG(emissao) OVER (PARTITION BY cliente ORDER BY emissao) AS lag_emissao
  FROM pedidos_efetivos
)
WHERE lag_emissao IS NOT NULL
GROUP BY cliente
ORDER BY media_dias_entre_pedidos ASC;
