WITH months AS (
  SELECT mes, ROW_NUMBER() OVER (ORDER BY mes) AS rn
  FROM (SELECT DISTINCT mes FROM itens)
),
bimestre AS (
  SELECT i.codigo_produto,
         CASE
           WHEN m.rn BETWEEN 1 AND 2 THEN 1
           WHEN m.rn BETWEEN 3 AND 4 THEN 2
         END AS bimestre,
         SUM(i.quantidade) AS unidades
  FROM itens i
  JOIN months m ON i.mes = m.mes
  WHERE m.rn BETWEEN 1 AND 4
  GROUP BY i.codigo_produto, bimestre
),
pivot AS (
  SELECT codigo_produto,
         COALESCE(MAX(CASE WHEN bimestre = 1 THEN unidades END), 0) AS unidades_b1,
         COALESCE(MAX(CASE WHEN bimestre = 2 THEN unidades END), 0) AS unidades_b2
  FROM bimestre
  GROUP BY codigo_produto
),
diff AS (
  SELECT codigo_produto,
         unidades_b2 - unidades_b1 AS aumento
  FROM pivot
)
SELECT codigo_produto,
       ROUND(aumento, 2) AS aumento_unidades
FROM diff
ORDER BY aumento DESC
LIMIT 1;
