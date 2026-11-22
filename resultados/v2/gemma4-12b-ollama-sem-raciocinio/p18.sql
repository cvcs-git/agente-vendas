SELECT DISTINCT cliente
FROM itens
WHERE descricao LIKE '%alça%'
  AND (cliente LIKE '%alça%' OR nome_fantasia LIKE '%alça%')
  AND mes <= '2026-08'
