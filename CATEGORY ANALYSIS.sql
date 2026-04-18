#Revenue by Category
select p.category,sum(o.quantity*p.price)as revenue from products p
join orders o on p.product_id=o.product_id
group by category;

#Best Category
select p.category as best_Category,sum(o.quantity*p.price)as revenue from products p
join orders o on p.product_id=o.product_id
group by category order by revenue desc 
limit 1;