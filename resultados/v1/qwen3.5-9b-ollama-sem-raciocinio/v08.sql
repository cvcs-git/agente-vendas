SELECT 
    v."Razão Social" AS Cliente,
    COUNT(CASE WHEN v."Nota" LIKE 'NFe%' AND v."Qnt" < 0 THEN 1 END) AS PedidosCancelados,
    COUNT(CASE WHEN v."Nota" NOT LIKE 'NFe%' OR v."Qnt" >= 0 THEN 1 END) AS PedidosEfetivos,
    ROUND(100.0 * COUNT(CASE WHEN v."Nota" LIKE 'NFe%' AND v."Qnt" < 0 THEN 1 END) / 
          NULLIF(COUNT(*), 0), 2) AS PercentualCancelado
FROM vendas v
WHERE strftime('%Y', v."Emissão") = '2026'
GROUP BY v."Razão Social"
HAVING COUNT(CASE WHEN v."Nota" LIKE 'NFe%' AND v."Qnt" < 0 THEN 1 END) > 0
ORDER BY PercentualCancelado DESC;
