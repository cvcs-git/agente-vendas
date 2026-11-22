SELECT mes, COUNT(*) AS ocorrencias
FROM itens
WHERE (cliente LIKE '%delta%' OR nome_fantasia LIKE '%delta%')
  AND produto_base = 'dosadora'
  AND tipo = 'venda'
GROUP BY mes
ORDER BY mes;
