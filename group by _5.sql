-- group by
select c.customer_name,count(o.order_id) as total_orders
from customers c
left join orders o
on c.customer_id = o.customer_id
group by c.customer_id;

--
SELECT c.customer_name, SUM(p.payment_amount) AS total_revenue
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN payments p
ON o.order_id = p.order_id
WHERE p.payment_status = 'Success'
GROUP BY c.customer_name;

--
SELECT AVG(payment_amount) AS avg_payment
FROM payments;


SELECT pr.category, SUM(oi.quantity * oi.unit_price) AS category_sales
FROM order_items oi
INNER JOIN products pr
ON oi.product_id = pr.product_id
GROUP BY pr.category;

SELECT c.customer_name, SUM(p.payment_amount) AS total_revenue
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN payments p
ON o.order_id = p.order_id
WHERE p.payment_status = 'Success'
GROUP BY c.customer_name
HAVING SUM(p.payment_amount) > 60000;
