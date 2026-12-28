-- Pergunta de negócio:
-- Como o valor dos pagamentos evoluiu mês a mês?

SELECT
SUBSTR(o.column4, 1, 7) AS mes,
SUM(CAST(p.column5 AS REAL)) AS total_pagamentos
FROM olist_orders_dataset AS o
JOIN olist_order_payments_dataset AS p
ON o.column1 = p.column1
WHERE o.column1 != 'order_id'
AND p.column1 != 'order_id'
GROUP BY SUBSTR(o.column4, 1, 7)
ORDER BY mes;

-- Resultado:
-- Foram identificados pagamentos entre setembro de 2016 e dezembro de 2018, com valores agrupados por mês.
