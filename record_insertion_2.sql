-- product table creation
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(50),
    cost_price DECIMAL(10,2),
    selling_price DECIMAL(10,2)
);

-- adding one additional column
alter table customers
add column city varchar(100);


show tables;

-- describe

describe customers;
describe products;
describe orders;
describe order_items;
describe payments;

-- data insertion
insert into customers(customer_name,email,city,signup_date) values("ram kumar","ram@gmail.com","chennai","2024-01-10"),
('Anu Priya', 'anu@gmail.com', 'Bangalore', '2024-02-15'),
('Kiran Raj', 'kiran@gmail.com', 'Hyderabad', '2024-03-12'),
('Sita Devi', 'sita@gmail.com', 'Chennai', '2024-04-05'),
('Vikram Singh', 'vikram@gmail.com', 'Mumbai', '2024-05-18');


INSERT INTO products (product_name, category, cost_price, selling_price) VALUES
('iPhone 15', 'Mobile', 65000.00, 79999.00),
('Samsung Galaxy S24', 'Mobile', 55000.00, 69999.00),
('Dell Inspiron Laptop', 'Laptop', 42000.00, 52999.00),
('HP Pavilion Laptop', 'Laptop', 45000.00, 58999.00),
('Boat Headphones', 'Accessories', 1200.00, 1999.00),
('Sony Earbuds', 'Accessories', 2500.00, 3999.00);

INSERT INTO orders (customer_id, order_date, order_status) VALUES
(1, '2024-06-01', 'Delivered'),
(2, '2024-06-03', 'Delivered'),
(1, '2024-06-10', 'Pending'),
(3, '2024-06-11', 'Delivered'),
(4, '2024-06-15', 'Cancelled'),
(5, '2024-06-18', 'Delivered');

iNSERT INTO payments (order_id, payment_method, payment_status, payment_amount, payment_date) VALUES
(1, 'Credit Card', 'Success', 83997.00, '2024-06-01'),
(2, 'UPI', 'Success', 52999.00, '2024-06-03'),
(3, 'Debit Card', 'Pending', 3999.00, '2024-06-10'),
(4, 'UPI', 'Success', 71998.00, '2024-06-11'),
(5, 'Credit Card', 'Failed', 58999.00, '2024-06-15'),
(6, 'Net Banking', 'Success', 60997.00, '2024-06-18');

