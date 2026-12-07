SELECT 
    codigo_produto,
    SUM(CASE WHEN mes BETWEEN '2026-01' AND '2026-02' THEN quantidade ELSE 0 END) AS primeiro_bimestre,
    SUM(CASE WHEN mes BETWEEN '2026-03' AND '2026-04' THEN quantidade ELSE 0 END) AS segundo_bimestre,
    (SUM(CASE WHEN mes BETWEEN '2026-03' AND '2026-04' THEN quantidade ELSE 0 END) - SUM(CASE WHEN mes BETWEEN '2026-01' AND '2026-02' THEN quantidade ELSE 0 END)) AS aumento
FROM itens
GROUP BY codigo_produto
ORDER BY aumento DESC
LIMIT 1;
