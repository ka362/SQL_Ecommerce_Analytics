-- query optimzation

explain
select * from orders
where customer_id = 1;


explain
select * from orders
where order_date = "2024-06-10";

