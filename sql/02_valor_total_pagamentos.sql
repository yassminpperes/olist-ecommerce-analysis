-- Pergunta de negócio:
-- Qual foi o valor total dos paganmentos registrados?

SELECT 
  SUM(CAST (column5 AS REAL) ) AS faturamento_total
FROM olist_order_payments_dataset
WHERE column1 != 'order_id';
 
-- Resultado obtido: R$ 16.008.872,12
