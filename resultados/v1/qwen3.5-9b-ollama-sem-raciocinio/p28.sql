SELECT SUM(v.Total) AS Faturamento
FROM vendas v
WHERE strftime('%Y-%m', v.Emissao) = '2026-05'
  AND v."Cidade/UF" LIKE '%Rio Grande do Norte%';
