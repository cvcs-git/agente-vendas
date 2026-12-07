WITH client_rev AS (
  SELECT cliente, SUM(faturamento) AS rev
  FROM itens
  GROUP BY cliente
),
tot AS (
  SELECT SUM(rev) AS total_rev
  FROM client_rev
),
cum AS (
  SELECT cliente,
         rev,
         SUM(rev) OVER (ORDER BY rev DESC) AS cum_rev,
         ROW_NUMBER() OVER (ORDER BY rev DESC) AS rn
  FROM client_rev
)
SELECT MIN(cum.rn) AS num_clients
FROM cum, tot
WHERE cum.cum_rev >= tot.total_rev * 0.8;
