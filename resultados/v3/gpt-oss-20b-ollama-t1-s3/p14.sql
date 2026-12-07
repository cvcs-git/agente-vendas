WITH faturamento_per_cliente AS (
  SELECT cliente, SUM(faturamento) AS fatur
  FROM itens
  GROUP BY cliente
),
total_faturamento AS (
  SELECT SUM(faturamento) AS total_fatur
  FROM itens
),
cumulative AS (
  SELECT
    fpc.cliente,
    fpc.fatur,
    SUM(fpc.fatur) OVER (ORDER BY fpc.fatur DESC) AS cum_fatur,
    tf.total_fatur
  FROM faturamento_per_cliente fpc
  CROSS JOIN total_faturamento tf
)
SELECT COUNT(*) AS numero_clientes
FROM (
  SELECT cliente,
         cum_fatur,
         total_fatur,
         CASE WHEN cum_fatur <= 0.8 * total_fatur THEN 1 END AS keep
  FROM cumulative
) AS filtered
WHERE keep = 1;
