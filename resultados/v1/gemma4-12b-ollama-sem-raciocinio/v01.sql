SELECT SUM(Qnt) 
FROM vendas 
WHERE "Descrição" LIKE '%tampa 38%' 
  AND cor = 'vermelha' 
  AND Emissão BETWEEN '2026-04-01 00:00:00' AND '2026-04-30 23:59:59' 
  AND Nota != 'NFe 2217';
