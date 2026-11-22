SELECT 
  v."Razão Social" AS Cliente,
  SUM(v."Total") AS Faturamento_Total
FROM vendas v
WHERE v."Nota" != 'NFe 2217'
GROUP BY v."Venda", v."Razão Social"
HAVING SUM(v."Total") > 0
ORDER BY Faturamento_Total DESC
LIMIT 1;
