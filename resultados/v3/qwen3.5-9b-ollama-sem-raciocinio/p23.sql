SELECT codigo_produto,
       SUM(quantidade) AS unidades_1o_bimestre,
       SUM(quantidade) AS unidades_2o_bimestre,
       (SUM(CASE WHEN mes BETWEEN '2026-04' AND '2026-05' THEN quantidade ELSE 0 END) -
        SUM(CASE WHEN mes BETWEEN '2026-01' AND '2026-02' THEN quantidade ELSE 0 END)) AS diferenca_unidades
FROM itens
WHERE tipo = 'venda'
GROUP BY codigo_produto
ORDER BY diferenca_unidades DESC
LIMIT 1;
