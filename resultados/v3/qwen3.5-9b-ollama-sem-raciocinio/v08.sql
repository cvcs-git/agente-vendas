SELECT 
    cliente,
    ROUND(100.0 * SUM(CASE WHEN tipo = 'cancelamento' THEN quantidade ELSE 0 END) / NULLIF(SUM(quantidade), 0), 2) AS percentual_cancelado
FROM itens
WHERE mes LIKE '2026-%'
GROUP BY cliente
ORDER BY percentual_cancelado DESC
LIMIT 1;
