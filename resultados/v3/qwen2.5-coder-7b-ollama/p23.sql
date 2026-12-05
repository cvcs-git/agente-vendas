SELECT produto_base, SUM(CASE WHEN mes BETWEEN '2026-01' AND '2026-06' THEN quantidade ELSE 0 END) - SUM(CASE WHEN mes BETWEEN '2026-07' AND '2026-12' THEN quantidade ELSE 0 END) AS aumento_unidades
FROM itens
GROUP BY produto_base
ORDER BY aumento_unidades DESC
LIMIT 1
