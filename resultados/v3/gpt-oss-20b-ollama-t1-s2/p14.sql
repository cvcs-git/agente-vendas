WITH totals AS (
    SELECT cliente, SUM(faturamento) AS total
    FROM itens
    GROUP BY cliente
),
ordered AS (
    SELECT cliente, total,
           SUM(total) OVER (ORDER BY total DESC) AS cum,
           ROW_NUMBER() OVER (ORDER BY total DESC) AS rn
    FROM totals
),
threshold AS (
    SELECT MIN(rn) AS num_clients
    FROM ordered,
         (SELECT SUM(faturamento) AS overall FROM itens) AS o
    WHERE cum >= 0.8 * o.overall
)
SELECT num_clients FROM threshold;
