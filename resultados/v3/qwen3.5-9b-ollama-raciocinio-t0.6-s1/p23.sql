SELECT codigo_produto, ROUND(SUM(CASE WHEN mes IN ('2026-01', '2026-02') THEN quantidade ELSE 0 END), 2) AS primeiro_bimestre, ROUND(SUM(CASE WHEN mes IN ('2026-03', '2026-04') THEN quantidade ELSE 0 END), 2) AS segundo_bimestre, ROUND((SUM(CASE WHEN mes IN ('2026-01', '2026-02') THEN quantidade ELSE 0 END) - SUM(CASE WHEN mes IN ('2026-03', '2026-04') THEN quantidade ELSE 0 END)), 2) AS aumento
FROM itens
WHERE mes IN ('2026-01', '2026-02', '2026-03', '2026-04') AND quantidade IS NOT NULL
GROUP BY codigo_produto
ORDER BY aumento DESC
LIMIT 1
