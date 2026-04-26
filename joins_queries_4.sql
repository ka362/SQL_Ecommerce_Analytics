USE ECOMMERCE_ANALYTICS_DB;

-- joins
-- inner join
select o.order_id,c.customer_name,o.order_date,o.order_status
from orders o
inner join customers c
on o.customer_id = c.customer_id;

-- left join
SELECT c.customer_name, o.order_id, o.order_status
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;

-- right join
SELECT o.order_id, o.order_status, p.payment_status, p.payment_amount
FROM orders o
RIGHT JOIN payments p
ON o.order_id = p.order_id;

SELECT o.order_id, p.product_name, oi.quantity, oi.unit_price
FROM orders o
INNER JOIN order_items oi
ON o.order_id = oi.order_id
INNER JOIN products p
ON oi.product_id = p.product_id;