SELECT 
    cliente,
    q1_faturamento,
    q2_faturamento,
    ROUND(((q2_faturamento - q1_faturamento) / q1_faturamento) * 100, 2) AS percentual_variacao,
    CASE WHEN ((q2_faturamento - q1_faturamento) / q1_faturamento) > 0 THEN 'Crescimento' ELSE 'Queda' END AS status
FROM (
    SELECT 
        cliente,
        SUM(CASE WHEN substr(emissao, 6, 2) IN ('01','02','03') THEN faturamento ELSE 0 END) AS q1_faturamento,
        SUM(CASE WHEN substr(emissao, 6, 2) IN ('04','05','06') THEN faturamento ELSE 0 END) AS q2_faturamento
    FROM pedidos_efetivos
    WHERE substr(emissao, 1, 4) = '2026'
    GROUP BY cliente
) AS quarterly_totals
WHERE q1_faturamento > 0 AND q2_faturamento > 0;
