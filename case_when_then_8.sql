-- case when then like if else in python

select payment_id,payment_amount,
case
when payment_status = "success" then "paid"
when payment_status = "pending" then "waiting"
else "issue"
end as payment_result 
from payments;

SELECT c.customer_name,
       SUM(p.payment_amount) AS total_revenue,
       CASE
           WHEN SUM(p.payment_amount) >= 70000 THEN 'High Value'
           WHEN SUM(p.payment_amount) >= 50000 THEN 'Medium Value'
           ELSE 'Low Value'
       END AS customer_type
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN payments p
ON o.order_id = p.order_id
WHERE p.payment_status = 'Success'
GROUP BY c.customer_name;

