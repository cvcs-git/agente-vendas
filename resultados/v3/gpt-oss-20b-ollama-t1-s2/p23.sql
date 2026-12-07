SELECT codigo_produto, (q2 - q1) AS aumento
FROM (
  SELECT codigo_produto,
    SUM(CASE WHEN mes IN ('2026-01','2026-02') THEN quantidade ELSE 0 END) AS q1,
    SUM(CASE WHEN mes IN ('2026-03','2026-04') THEN quantidade ELSE 0 END) AS q2
  FROM itens
  GROUP BY codigo_produto
) AS t
ORDER BY (q2 - q1) DESC
LIMIT 1;
