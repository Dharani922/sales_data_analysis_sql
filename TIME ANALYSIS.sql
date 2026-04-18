#Monthly Revenue
select month(order_date)as month,sum(o.quantity*p.price)as revenue 
from products p join orders o on
o.product_id=p.product_id 
group by month order by month;

#highest revenue month
select month(order_date)as month,sum(o.quantity*p.price)as revenue 
from products p join orders o on
o.product_id=p.product_id 
group by month order by revenue desc limit 1;

#lowest revenue month
select month(order_date)as month,sum(o.quantity*p.price)as revenue 
from products p join orders o on
o.product_id=p.product_id 
group by month order by revenue asc limit 1;


