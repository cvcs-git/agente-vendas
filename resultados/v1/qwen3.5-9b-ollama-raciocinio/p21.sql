SELECT strftime('%Y-%m', Emissão) AS mes
FROM vendas
WHERE (Razão Social LIKE '%Delta%' OR Nome Fantasia LIKE '%Delta%')
AND LOWER(Descrição) LIKE '%tampa preta%'
AND Qnt > 0
ORDER BY Emissão DESC
LIMIT 1;
