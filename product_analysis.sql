#BUSINESS OVERVIEW
#Total revenue

select sum(p.price*o.quantity)as Total_sales 
from products p join orders o on
p.product_id=o.product_id;

#total orders

select count(*)as Total_order from orders;

#total quantity

select sum(quantity)as total_Quantity from orders;

#Average Order Value

select avg(p.price* o.quantity) as avg_order_Value from 
products p join orders o on p.product_id=o.product_id;

#PRODUCT ANALYSIS
#top 5 products by revenue
select product_name,sum(p.price*o.quantity)as revenue from 
products p join orders o on 
p.product_id=o.product_id
group by product_name order by revenue desc limit 5;

#Most Sold Product
select p.product_id,p.product_name,max(quantity)as sold_most from 
products p join orders o on
p.product_id=o.product_id group by product_id order by sold_most desc limit 1;

#Least Performing Product
select p.product_id,p.product_name,sum(p.price*o.quantity)as sales_price from
products p join orders o on
p.product_id=o.product_id group by product_id order by sales_price asc limit 1;

#Revenue per Product
select p.product_name,sum(p.price*o.quantity)as revenue from
products p join orders o on
p.product_id=o.product_id group by p.product_name;

#Second Highest Revenue Product
select p.product_name,sum(p.price*o.quantity)as revenue from products p join 
orders o on o.product_id=p.product_id 
group by product_name
order by revenue desc limit 1 offset 1;

#Rank Products
select product_name,sum(p.price*o.quantity)as revenue,
rank() over(order by sum(p.price*o.quantity) desc)as rank_no 
from products p join orders o on p.product_id=o.product_id
group by product_name;






