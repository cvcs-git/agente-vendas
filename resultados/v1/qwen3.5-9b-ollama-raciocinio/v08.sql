SELECT 
    "Razão Social",
    COUNT(CASE WHEN "Total" < 0 THEN 1 END) AS pedidos_cancelados,
    COUNT(*) AS total_pedidos,
    ROUND((COUNT(CASE WHEN "Total" < 0 THEN 1 END) * 100.0 / COUNT(*)), 2) AS percentual_cancelado
FROM vendas
WHERE "Emissão" >= '2026-01-01' AND "Emissão" <= '2026-12-31'
GROUP BY "Razão Social"
ORDER BY percentual_cancelado DESC
LIMIT 1;
