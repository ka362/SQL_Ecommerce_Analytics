-- window functions -- rank, dense rank, row_number

select category,product_name,selling_price,
RANK() over (partition by category order by selling_price desc)
as category_rank
from products;

SELECT customer_name, total_revenue,
       ROW_NUMBER() OVER (ORDER BY total_revenue DESC) AS row_num
FROM (
    SELECT c.customer_name, SUM(p.payment_amount) AS total_revenue
    FROM customers c
    INNER JOIN orders o
    ON c.customer_id = o.customer_id
    INNER JOIN payments p
    ON o.order_id = p.order_id
    WHERE p.payment_status = 'Success'
    GROUP BY c.customer_name
) t;


SELECT customer_name, total_revenue,
       ROW_NUMBER() OVER (ORDER BY total_revenue DESC) AS row_num
FROM (
    SELECT c.customer_name, SUM(p.payment_amount) AS total_revenue
    FROM customers c
    INNER JOIN orders o
    ON c.customer_id = o.customer_id
    INNER JOIN payments p
    ON o.order_id = p.order_id
    WHERE p.payment_status = 'Success'
    GROUP BY c.customer_name
) t;


SELECT customer_name, total_revenue,
       DENSE_RANK() OVER (ORDER BY total_revenue DESC) AS dense_rank_no
FROM (
    SELECT c.customer_name, SUM(p.payment_amount) AS total_revenue
    FROM customers c
    INNER JOIN orders o
    ON c.customer_id = o.customer_id
    INNER JOIN payments p
    ON o.order_id = p.order_id
    WHERE p.payment_status = 'Success'
    GROUP BY c.customer_name
) t;