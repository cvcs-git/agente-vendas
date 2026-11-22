SELECT COUNT(DISTINCT "Razão Social") AS clientes
FROM vendas
WHERE strftime('%Y-%m', "Emissão") = '2026-06';
