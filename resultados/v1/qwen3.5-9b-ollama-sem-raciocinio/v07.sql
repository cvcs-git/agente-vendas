SELECT 
    SUM(CASE WHEN "Vendedor" = 'B' THEN "Total" ELSE 0 END) AS Participacao_Vendedor_B,
    SUM("Total") AS Faturamento_Total
FROM vendas
WHERE "Emissão" >= datetime('now', '-2 months')
  AND "Emissão" < datetime('now', '-1 month');
