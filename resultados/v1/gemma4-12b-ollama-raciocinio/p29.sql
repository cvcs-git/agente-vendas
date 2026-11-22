```sql
SELECT
  SUM(Total) AS Faturamento
FROM vendas
WHERE
  Descrição LIKE '%dosadora%'
  AND "Cidade/UF" LIKE '%Paulista%'
  AND Emissão BETWEEN '2026-04-01 00:00:00' AND '2026-04-30 23:59:59';
```
