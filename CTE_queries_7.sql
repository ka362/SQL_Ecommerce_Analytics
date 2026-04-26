--  CTE
with customer_revenue as (
select c.customer_id,c.customer_name,sum(payment_amount) as total_amount
from customers c
inner join orders o
on c.customer_id = o.customer_id
inner join payments p
on o.order_id = p.order_id
where p.payment_status = "success"
group by c.customer_id,
c.customer_name
)
select * from customer_revenue
order by total_amount desc;

WITH monthly_revenue AS (
    SELECT DATE_FORMAT(payment_date, '%Y-%m') AS month_name,
           SUM(payment_amount) AS total_revenue
    FROM payments
    WHERE payment_status = 'Success'
    GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
)
SELECT *
FROM monthly_revenue;