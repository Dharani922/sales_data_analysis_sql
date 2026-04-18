#Revenue by City

select c.city,sum(o.quantity*p.price)as revenue from customers c join
orders o on c.customer_id=o.customer_id join
products p on p.product_id=o.product_id 
group by c.city;

#top city
select c.city,sum(o.quantity*p.price)as revenue from customers c join
orders o on c.customer_id=o.customer_id join
products p on p.product_id=o.product_id 
group by c.city order by revenue desc limit 1;

#lowest city
select c.city,sum(o.quantity*p.price)as revenue from customers c join
orders o on c.customer_id=o.customer_id join
products p on p.product_id=o.product_id 
group by c.city order by revenue limit 1;