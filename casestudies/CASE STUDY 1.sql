--case stydy 1--

use BBAutomobile
select c.customer_id,c.first_name,c.last_name,o.order_status , o.order_id, o.order_date from customers c
inner join 
orders o
on
c.customer_id=o.customer_id
where o.order_status=1 or o.order_status=4
order by o.order_date desc ;
