```sql
WITH VendasAgrupadas AS (
    SELECT
        "Razão Social",
        "#",
        "Descrição",
        SUM("Qnt") AS TotalQtd
    FROM vendas
    WHERE "Nota" != 'NFe 2217'
    GROUP BY "Razão Social", "#"
)
SELECT "Razão Social", "#", "Descrição", TotalQtd
FROM (
    SELECT
        "Razão Social",
        "#",
        "Descrição",
        TotalQtd,
        ROW_NUMBER() OVER (PARTITION BY "Razão Social" ORDER BY TotalQtd DESC) as rank
    FROM VendasAgrupadas
)
WHERE rank = 1;
```
