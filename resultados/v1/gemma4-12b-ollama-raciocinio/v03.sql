```sql
SELECT MAX("Emissão") FROM vendas WHERE ("Razão Social" LIKE '%Atacado Omega%' OR "Nome Fantasia" LIKE '%Atacado Omega%') AND "Qnt" < 0;
```
