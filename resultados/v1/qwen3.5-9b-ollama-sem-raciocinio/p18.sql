SELECT DISTINCT v."Razão Social" AS Cliente
FROM vendas v
WHERE v."Descrição" LIKE '%alça%'
  AND v."Emissão" <= '2026-08-31';
