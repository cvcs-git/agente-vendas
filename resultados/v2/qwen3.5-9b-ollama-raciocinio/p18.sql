SELECT DISTINCT cliente
FROM itens
WHERE mes <= '2026-08'
  AND descricao LIKE '%alça%'
ORDER BY cliente
