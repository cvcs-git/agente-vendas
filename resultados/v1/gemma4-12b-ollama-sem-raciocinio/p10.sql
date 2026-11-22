SELECT COUNT(DISTINCT cliente) FROM pedidos_efetivos WHERE strftime('%Y-%m', emissao) = '2026-06';
