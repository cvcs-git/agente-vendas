```sql
SELECT DISTINCT strftime('%m', Emissão) AS Mes
FROM vendas
WHERE (Razão Social LIKE '%Delta%' OR Nome Fantasia LIKE '%Delta%')
  AND Descrição LIKE '%dosadora%'
  AND strftime('%Y', Emissão) = '2026';
```
