SELECT "#", "Descrição", SUM(Qnt) AS total_unidades
FROM vendas
WHERE Nota != 'NFe 2217' AND Emissão >= '2026-01-01' AND Emissão < '2027-01-01'
GROUP BY "#"
ORDER BY total_unidades DESC
LIMIT 1;
