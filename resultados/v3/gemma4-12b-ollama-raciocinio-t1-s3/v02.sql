SELECT SUM(quantidade) AS unidades
FROM itens
WHERE mes = '2026-01'
  AND categoria = 'TAMPA'
  AND medida = '26MM'
