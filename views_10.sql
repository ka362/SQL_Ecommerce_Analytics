-- views
use ecommerce_analytics_db;
create view customer_revenue_view as
select c.customer_name, sum(payment_amount) as total_revenue
from customers c
inner join orders o
on c.customer_id = o.customer_id
inner join payments p
on o.order_id = p.order_id
where p.payment_status = "success"
group by c.customer_name;

select * from customer_revenue_view;

desc orders;