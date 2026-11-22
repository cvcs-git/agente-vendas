```sql
SELECT COUNT(DISTINCT Nota) FROM vendas WHERE Qnt < 0 AND strftime('%Y', Emissão) = '2026';
```
