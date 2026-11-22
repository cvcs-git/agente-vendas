SELECT SUM(ABS(Total)) FROM vendas WHERE Qnt < 0 AND Emissão >= '2026-01-01 00:00:00' AND Emissão <= '2026-12-31 23:59:59';
