SELECT COUNT(DISTINCT v."Razão Social") AS "Clientes atendidos"
FROM vendas v
WHERE v."Vendedor" = 'A'
  AND strftime('%Y-%m', v."Emissão") = '2026-05';
