-- commit roll back
start transaction;

insert into customers(customer_name,email,city,signup_date) values("test user","user@gmail","pune","2024-06-20");
commit;

start transaction;

insert into customers(customer_name,email,city,signup_date) values("roll user","roll@gmail","delhi","2024-06-21");
rollback;
