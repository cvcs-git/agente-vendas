WITH
q1 AS (
  SELECT cliente, SUM(faturamento) AS rev_q1
  FROM itens
  WHERE mes BETWEEN '2026-01' AND '2026-03'
  GROUP BY cliente
),
q2 AS (
  SELECT cliente, SUM(faturamento) AS rev_q2
  FROM itens
  WHERE mes BETWEEN '2026-04' AND '2026-06'
  GROUP BY cliente
),
joined AS (
  SELECT q1.cliente,
         q1.rev_q1,
         IFNULL(q2.rev_q2,0) AS rev_q2
  FROM q1
  LEFT JOIN q2 USING (cliente)
)
SELECT cliente,
       ROUND(((rev_q2 - rev_q1)/rev_q1)*100, 1) AS percentual
FROM joined
WHERE rev_q1 <> 0
ORDER BY percentual DESC;
