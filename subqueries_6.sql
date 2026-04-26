-- sub queries

select product_name,selling_price
from products
where selling_price >(
select avg(selling_price)
from products
);

SELECT customer_name
FROM customers
WHERE customer_id IN (
    SELECT o.customer_id
    FROM orders o
    INNER JOIN payments p
    ON o.order_id = p.order_id
    WHERE p.payment_amount > (
        SELECT AVG(payment_amount)
        FROM payments
    )
);