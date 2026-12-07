SELECT day_name, ROUND(SUM(faturamento), 2) AS faturamento
FROM (
  SELECT
    CASE strftime('%w', emissao)
      WHEN '0' THEN 'domingo'
      WHEN '1' THEN 'segunda'
      WHEN '2' THEN 'terca'
      WHEN '3' THEN 'quarta'
      WHEN '4' THEN 'quinta'
      WHEN '5' THEN 'sexta'
      WHEN '6' THEN 'sabado'
    END AS day_name,
    faturamento
  FROM itens
) AS t
GROUP BY day_name
ORDER BY faturamento DESC
LIMIT 1;
