```sql
WITH FaturamentoTotal AS (
    SELECT SUM("Total") as total_geral FROM vendas
),
RankingClientes AS (
    SELECT 
        "Razão Social", 
        SUM("Total") as faturamento_cliente
    FROM vendas
    GROUP BY "Razão Social"
    ORDER BY faturamento_cliente DESC
    LIMIT 1
)
SELECT 
    "Razão Social", 
    faturamento_cliente,
    (faturamento_cliente * 100.0 / (SELECT total_geral FROM FaturamentoTotal)) as percentual
FROM RankingClientes;
```
