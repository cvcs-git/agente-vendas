SELECT 
    "produto_base" AS Produto,
    SUM("Qnt") AS Unidades_Vendidas
FROM vendas
WHERE Emissão >= '2026-01-01' AND Emissão < '2027-01-01'
  AND "Nota" != 'NFe 2217'
GROUP BY "produto_base"
ORDER BY Unidades_Vendidas DESC
LIMIT 1;
