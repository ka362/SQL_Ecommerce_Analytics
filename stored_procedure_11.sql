-- stored procedure

delimiter $$
create procedure
get_orders_by_status(in input_status varchar(50))
begin
select * from orders
where order_status = input_status;
end $$

delimiter ;

call get_orders_by_status("delivered");