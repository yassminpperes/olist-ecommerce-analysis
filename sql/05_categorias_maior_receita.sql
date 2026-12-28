-- Pergunta de negócio:
-- Quais categorias de produtos geraram mais receita?

SELECT
COALESCE(t.column2, p.column2) AS categoria,
ROUND(SUM(CAST(i.column6 AS REAL)), 2) AS receita_total
FROM olist_order_items_dataset AS i
JOIN olist_products_dataset AS p
ON i.column3 = p.column1
LEFT JOIN product_category_name_translation AS t
ON p.column2 = t.column1
WHERE i.column1 != 'order_id'
AND p.column1 != 'product_id'
AND t.column1 != 'product_category_name'
GROUP BY categoria
ORDER BY receita_total DESC
LIMIT 5;

-- Resultado obtido:
-- Top 5 categorias com maior receita:
-- 1. health_beauty
-- 2. watches_gifts
-- 3. bed_bath_table
-- 4. sports_leisure
-- 5. computers_acessories
