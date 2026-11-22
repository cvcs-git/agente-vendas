```sql
WITH PedidosOrdenados AS (
    SELECT 
        cliente,
        emissao,
        LAG(emissao) OVER (PARTITION BY cliente ORDER BY emissao) as emissao_anterior
    FROM pedidos_efetivos
),
DiferencasDias AS (
    SELECT 
        cliente,
        JULIANDAY(emissao) - JULIANDAY(emissao_anterior) as dias_entre_pedidos
    FROM PedidosOrdenados
    WHERE emissao_anterior IS NOT NULL
)
SELECT 
    cliente,
    AVG(dias_entre_pedidos) as media_dias
FROM DiferencasDias
GROUP BY cliente
ORDER BY media_dias ASC;
```
