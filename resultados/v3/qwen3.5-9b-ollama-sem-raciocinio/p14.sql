SELECT SUM(clientes_top) AS total_clientes_80pct
FROM (
    SELECT COUNT(DISTINCT cliente) AS clientes_top
    FROM itens
    WHERE tipo = 'venda'
      AND mes IN ('2026-07', '2026-08')
)
