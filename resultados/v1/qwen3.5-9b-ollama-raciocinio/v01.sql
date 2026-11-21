SELECT SUM(Qnt)
FROM vendas
WHERE "#" = 38 AND "cor" = 'vermelha' AND strftime('%Y-%m', "Emissão") = '2026-04' AND "Nota" != 'NFe 2217';
