SELECT 
  "produto_base" || ' - ' || "cor" AS "Produto",
  SUM("Qnt") AS "Unidades Vendidas"
FROM vendas
WHERE Emissão >= datetime('now', '-1 month')
  AND Emissão < datetime('now')
  AND "Nota" != 'NFe 2217'
GROUP BY "produto_base", "cor"
ORDER BY "Unidades Vendidas" DESC
LIMIT 1;
