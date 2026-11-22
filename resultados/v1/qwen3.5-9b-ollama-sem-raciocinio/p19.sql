SELECT COUNT(*) AS total_devolucoes
FROM vendas
WHERE Emissa >= datetime('now', 'start of year')
  AND Qnt < 0;
