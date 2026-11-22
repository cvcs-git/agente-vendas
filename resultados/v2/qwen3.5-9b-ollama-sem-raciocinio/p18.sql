SELECT DISTINCT cliente
FROM itens
WHERE codigo_produto IN (
    SELECT codigo_produto
    FROM itens
    WHERE descricao LIKE '%alça%'
)
AND tipo = 'venda'
ORDER BY cliente;
