SELECT COUNT(*) FROM vendas WHERE Qnt < 0 AND SUBSTR(Emissão, 1, 4) = '2026';
