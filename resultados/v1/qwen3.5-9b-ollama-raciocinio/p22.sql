SELECT CASE WHEN COUNT(*) = 0 THEN 'SEM DADOS: Nenhum registro encontrado para Delta em tampa 26 em março de 2026' ELSE SUM(v."Total") END AS gasto
FROM vendas v
WHERE (UPPER(v."Razão Social") LIKE '%DELTA%' OR UPPER(v."Nome Fantasia") LIKE '%DELTA%')
AND (UPPER(v."Descrição") LIKE '%TAMPA 26%' OR UPPER(v.produto_base) LIKE '%TAMPA 26%')
AND v."Emissão" >= '2026-03-01' AND v."Emissão" < '2026-04-01';
