SELECT MAX(emissao) AS ultimo_cancelamento
FROM itens
WHERE tipo = 'cancelamento'
  AND (cliente LIKE '%atacado omega%' OR nome_fantasia LIKE '%atacado omega%');
