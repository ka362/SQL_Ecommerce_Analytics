-- index
create index idx_orders_customer_id on orders(customer_id);

create index idx_orders_order_date on orders(order_date);

show index from orders;