SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
select* from payments;

-- select commands

SELECT customer_name, city FROM customers;

SELECT * FROM customers
WHERE city = 'Chennai';

SELECT * FROM orders
WHERE order_status = 'Delivered';

SELECT * FROM products
ORDER BY selling_price DESC;

select*from customers
where city = "chennai" and signup_date >= "2024-01-01";