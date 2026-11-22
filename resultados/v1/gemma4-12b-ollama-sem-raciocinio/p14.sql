```sql
WITH FaturamentoPorCliente AS (
    SELECT 
        cliente, 
        SUM(faturamento) as total_faturamento
    FROM pedidos_efetivos
    GROUP BY cliente
),
RankingFaturamento AS (
    SELECT 
        total_faturamento,
        SUM(total_faturamento) OVER () as faturamento_total
    FROM FaturamentoPorCliente
),
ClientesAcumulados AS (
    SELECT 
        cliente,
        total_faturamento,
        SUM(total_faturamento) OVER (ORDER BY total_faturamento DESC) as faturamento_acumulado,
        faturamento_total
    FROM FaturamentoPorCliente
)
SELECT COUNT(*) 
FROM ClientesAcumulados 
WHERE faturamento_acumulado <= (faturamento_total * 0.8)
ORDER BY faturamento_acumulado DESC
LIMIT 1;
```
