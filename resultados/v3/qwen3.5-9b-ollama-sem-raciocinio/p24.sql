SELECT mes
FROM pedidos_efetivos
WHERE cliente_busca LIKE '%delta%' OR nome_fantasia_busca LIKE '%delta%'
  AND categoria = 'DOSADORA'
GROUP BY mes
ORDER BY mes;
