SELECT codigo_produto,
       (SUM(CASE WHEN mes >= '2026-04' AND mes < '2026-07' THEN quantidade ELSE 0 END) -
        SUM(CASE WHEN mes >= '2026-01' AND mes < '2026-04' THEN quantidade ELSE 0 END)) AS aumento_unidades
FROM itens
GROUP BY codigo_produto
HAVING aumento_unidades > 0
ORDER BY aumento_unidades DESC
LIMIT 1;
