SELECT codigo_produto,
       COALESCE(SUM(CASE WHEN mes IN ('2026-01', '2026-02') THEN quantidade ELSE 0 END), 0) AS unid_primeiro,
       COALESCE(SUM(CASE WHEN mes IN ('2026-03', '2026-04') THEN quantidade ELSE 0 END), 0) AS unid_segundo,
       (COALESCE(SUM(CASE WHEN mes IN ('2026-03', '2026-04') THEN quantidade ELSE 0 END), 0) - COALESCE(SUM(CASE WHEN mes IN ('2026-01', '2026-02') THEN quantidade ELSE 0 END), 0)) AS aumento
FROM itens
GROUP BY codigo_produto
HAVING (COALESCE(SUM(CASE WHEN mes IN ('2026-03', '2026-04') THEN quantidade ELSE 0 END), 0) - COALESCE(SUM(CASE WHEN mes IN ('2026-01', '2026-02') THEN quantidade ELSE 0 END), 0)) > 0
ORDER BY aumento DESC
LIMIT 1;
