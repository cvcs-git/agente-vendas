WITH client_rev AS (
  SELECT cliente, SUM(faturamento) AS rev
  FROM itens
  GROUP BY cliente
),
client_rev_ordered AS (
  SELECT cliente, rev,
         SUM(rev) OVER (ORDER BY rev DESC) AS cum_rev,
         ROW_NUMBER() OVER (ORDER BY rev DESC) AS rn
  FROM client_rev
),
total_rev AS (
  SELECT SUM(rev) AS total_rev FROM client_rev
),
threshold AS (
  SELECT MIN(rn) AS threshold_rn
  FROM client_rev_ordered, total_rev
  WHERE cum_rev >= 0.8 * total_rev
)
SELECT threshold_rn AS num_clients
FROM threshold;
