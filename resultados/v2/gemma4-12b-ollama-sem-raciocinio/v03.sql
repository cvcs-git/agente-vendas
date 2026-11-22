SELECT MAX(emissao) AS ultimo_cancelamento
FROM itens
WHERE (cliente LIKE '%Atacado Omega%' OR nome_fantasia LIKE '%Atacado Omega%')
  AND tipo = 'cancelamento'
