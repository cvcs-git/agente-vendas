WITH t AS (
    SELECT cliente,
           CASE
               WHEN substr(mes,6,2) IN ('01','02','03') THEN 1
               WHEN substr(mes,6,2) IN ('04','05','06') THEN 2
           END AS trimestre,
           SUM(faturamento) AS fat
    FROM itens
    WHERE substr(mes,1,4) = '2026' AND substr(mes,6,2) <= '06'
    GROUP BY cliente, trimestre
),
q1 AS (
    SELECT cliente, fat AS f1 FROM t WHERE trimestre = 1
),
q2 AS (
    SELECT cliente, fat AS f2 FROM t WHERE trimestre = 2
)
SELECT q2.cliente,
       ROUND((q2.f2 - q1.f1)/NULLIF(q1.f1,0)*100, 1) AS variacao_percentual
FROM q2
JOIN q1 ON q2.cliente = q1.cliente;
