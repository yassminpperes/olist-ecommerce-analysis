-- Pergunta de negócio:
-- Qual é o ticket médio por pedido?

SELECT
AVG(total_pedido) AS ticket_medio
FROM (
SELECT
column1 AS order_id,
SUM(CAST(column5 AS REAL)) AS total_pedido
FROM olist_order_payments_dataset
WHERE column1 != 'order_id'
GROUP BY column1
);

-- Resultado obtido: R$ 160,99
