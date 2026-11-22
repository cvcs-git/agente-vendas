```sql
WITH faturamento_trimestre AS (
    SELECT 
        "Razão Social",
        CASE 
            WHEN "Emissão" BETWEEN '2026-01-01 00:00:00' AND '2026-03-31 23:59:59' THEN 'T1'
            WHEN "Emissão" BETWEEN '2026-04-01 00:00:00' AND '2026-06-30 23:59:59' THEN 'T2'
        END AS trimestre,
        "Total" as valor_item
    FROM vendas
    WHERE "Nota" != 'NFe 2217'
),
resumo_trimestre AS (
    SELECT 
        "Razão Social",
        SUM(CASE WHEN trimestre = 'T1' THEN valor_item ELSE 0 END) as faturamento_t1,
        SUM(CASE WHEN trimestre = 'T2' THEN valor_item ELSE 0 END) as faturamento_t2
    FROM faturamento_trimestre
    WHERE trimestre IS NOT NULL
    GROUP BY "Razão Social"
)
SELECT 
    "Razão Social",
    faturamento_t1,
    faturamento_t2,
    CASE 
        WHEN faturamento_t1 = 0 THEN NULL 
        ELSE ((faturamento_t2 - faturamento_t1) / faturamento_t1) * 100 
    END as percentual_crescimento
FROM resumo_trimestre
WHERE faturamento_t1 IS NOT NULL AND faturamento_t2 IS NOT NULL
ORDER BY percentual_crescimento DESC;
```
