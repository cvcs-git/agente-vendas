SELECT COUNT(*) AS total_devolucoes
FROM itens
WHERE tipo = 'cancelamento' AND mes BETWEEN '2026-01' AND '2026-12'
