SELECT DISTINCT COALESCE(v."Razão Social", v."Nome Fantasia") AS Cliente
FROM vendas v
WHERE v."Emissão" <= '2026-08-31 23:59:59'
AND (LOWER(v."Descrição") LIKE '%alça%' OR LOWER(v."produto_base") LIKE '%alça%')
AND v."Qnt" > 0;
