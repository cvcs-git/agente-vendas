SELECT COUNT(DISTINCT "Vendedor") AS num_vendedores FROM vendas WHERE "Vendedor" IS NOT NULL AND "Vendedor" != '';
