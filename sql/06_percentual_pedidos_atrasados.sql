-- Pergunta de negócio:
-- Qual é o percentual de pedidos entregues com atraso?

SELECT
ROUND(
100.0 * SUM(
CASE
WHEN DATE(column7) > DATE(column8) THEN 1
ELSE 0
END
) / COUNT(*),
2
) AS percentual_atrasos
FROM olist_orders_dataset
WHERE column1 != 'order_id'
AND column3 = 'delivered'
AND column7 IS NOT NULL
AND column8 IS NOT NULL;

-- Resultado obtido: 6,77% dos pedidos entregues chegaram atrasados.
