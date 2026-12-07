SELECT 
  ROUND(AVG(CASE WHEN SUBSTR(mes, -2) BETWEEN '01' AND '04' THEN faturamento_mensal END), 2) AS primeira_metade_avg,
  ROUND(AVG(CASE WHEN SUBSTR(mes, -2) BETWEEN '05' AND '08' THEN faturamento_mensal END), 2) AS segunda_metade_avg,
  ROUND(((AVG(CASE WHEN SUBSTR(mes, -2) BETWEEN '05' AND '08' THEN faturamento_mensal END) - AVG(CASE WHEN SUBSTR(mes, -2) BETWEEN '01' AND '04' THEN faturamento_mensal END)) / 
  AVG(CASE WHEN SUBSTR(mes, -2) BETWEEN '01' AND '04' THEN faturamento_mensal END) * 100), 1) AS variação_percentual
FROM (
  SELECT mes, SUM(faturamento) AS faturamento_mensal
  FROM itens
  WHERE mes LIKE '2026-%'
  GROUP BY mes
);
