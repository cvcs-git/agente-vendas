SELECT DISTINCT mes
FROM itens
WHERE (cliente LIKE '%Delta%' OR nome_fantasia LIKE '%Delta%')
  AND descricao LIKE '%dosadora%'
  AND mes BETWEEN '2026-01' AND '2026-12'
ORDER BY mes
