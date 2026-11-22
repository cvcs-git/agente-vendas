SELECT SUM(Qnt) AS total_vendido
FROM vendas
WHERE produto_base = 'Tampa 26'
  AND Emissão >= datetime('2026-01-01')
  AND Emissão < datetime('2026-02-01');
