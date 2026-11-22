```sql
SELECT
  SUM(v.Total) AS faturamento
FROM vendas v
JOIN pedidos_efetivos pe ON v.Venda = pe.pedido
WHERE
  (v."Razão Social" LIKE '%Delta%' OR v."Nome Fantasia" LIKE '%Delta%')
  AND v.produto_base = 'tampa 26'
  AND strftime('%m', pe.emissao) = '03'
  AND strftime('%Y', pe.emissao) = '2026';
```
