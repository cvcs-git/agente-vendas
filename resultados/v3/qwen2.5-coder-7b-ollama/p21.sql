SELECT MAX(mes) AS mes_ultima_compra
FROM itens
WHERE cliente_busca LIKE '%delta%' AND cor = 'PRETO' AND produto_base = 'TAMPA PCO 26MM'
