#Top 5 Customers
select c.customer_name,sum(p.price*o.quantity)as total from 
customers c join orders o on
c.customer_id=o.customer_id join
products p on p.product_id=o.product_id
group by customer_name order by total desc limit 5;

#Repeat Customers
select c.customer_id,c.customer_name,count(*)as total from customers c
group by c.customer_id having count(*) >1;

#Customers Above Average Spending

select c.customer_name,sum(p.price*o.quantity)as total_spent from
customers c join orders o on
c.customer_id=o.customer_id join 
products p on p.product_id=o.product_id
group by c.customer_name having total_spent >
(select avg(spent) from (select o.customer_id,sum(p.price*o.quantity)as spent from products p join orders o on 
p.product_id=o.product_id group by o.customer_id) t );

#Customer Segmentation

select c.customer_name,sum(p.price*o.quantity) as revenue,
case 
	when sum(p.price*o.quantity)>90000 then "High"
    when sum(p.price*o.quantity)>50000 then "Medium"
    else "low"
    end as category
from customers c join orders o on
c.customer_id=o.customer_id join products p
on o.product_id=p.product_id 
group by c.customer_name;

