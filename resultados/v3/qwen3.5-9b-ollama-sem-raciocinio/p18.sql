SELECT DISTINCT cliente
FROM itens
WHERE produto_base = 'DOSADORA R2 28/43'
  AND cor = 'AZUL'
  AND emissao <= '2026-08-31'
ORDER BY cliente;
