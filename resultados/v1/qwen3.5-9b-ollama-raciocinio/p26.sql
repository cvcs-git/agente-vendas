SELECT "#", "Descrição", SUM(Qnt) AS total_qnt
FROM vendas
WHERE Nota != 'NFe 2217'
GROUP BY "#"
ORDER BY total_qnt DESC
LIMIT 1;
