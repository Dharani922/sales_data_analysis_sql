drop database if exists sales;
create database sales;
use sales;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

INSERT INTO customers VALUES
(1,'Arun','Chennai'),(2,'Priya','Madurai'),(3,'Karthik','Chennai'),
(4,'Divya','Coimbatore'),(5,'Vijay','Chennai'),
(6,'Meena','Trichy'),(7,'Suresh','Chennai'),
(8,'Lakshmi','Madurai'),(9,'Ravi','Chennai'),
(10,'Anitha','Coimbatore'),
(11,'Kumar','Trichy'),(12,'Deepa','Chennai'),
(13,'Rahul','Madurai'),(14,'Sneha','Chennai'),
(15,'Ajay','Coimbatore'),(16,'Pooja','Trichy'),
(17,'Mani','Chennai'),(18,'Nisha','Madurai'),
(19,'Hari','Chennai'),(20,'Latha','Coimbatore');

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price INT
);

INSERT INTO products VALUES
(101,'Laptop','Electronics',55000),
(102,'Phone','Electronics',20000),
(103,'Shoes','Fashion',2000),
(104,'Watch','Fashion',3000),
(105,'Shirt','Fashion',1200),
(106,'Tablet','Electronics',30000),
(107,'Headphones','Electronics',5000),
(108,'Bag','Fashion',1500),
(109,'Camera','Electronics',45000),
(110,'Jeans','Fashion',2500);

CREATE TABLE orders (
    order_id INT,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE
);

INSERT INTO orders VALUES
(1,1,101,1,'2023-01-05'),
(2,2,102,2,'2023-01-07'),
(3,3,103,3,'2023-01-10'),
(4,4,104,1,'2023-02-12'),
(5,5,101,1,'2023-02-18'),
(6,6,102,1,'2023-03-01'),
(7,7,105,2,'2023-03-05'),
(8,8,101,1,'2023-03-10'),
(9,9,103,2,'2023-04-02'),
(10,10,102,1,'2023-04-15'),
(11,11,106,1,'2023-05-01'),
(12,12,107,2,'2023-05-03'),
(13,13,108,3,'2023-05-10'),
(14,14,109,1,'2023-05-15'),
(15,15,110,2,'2023-06-01'),
(16,16,101,1,'2023-06-05'),
(17,17,102,2,'2023-06-10'),
(18,18,103,1,'2023-06-12'),
(19,19,104,1,'2023-07-01'),
(20,20,105,3,'2023-07-05'),
(21,1,106,1,'2023-07-10'),
(22,2,107,2,'2023-07-15'),
(23,3,108,1,'2023-08-01'),
(24,4,109,1,'2023-08-05'),
(25,5,110,2,'2023-08-10'),
(26,6,101,1,'2023-08-12'),
(27,7,102,1,'2023-09-01'),
(28,8,103,2,'2023-09-05'),
(29,9,104,1,'2023-09-10'),
(30,10,105,2,'2023-09-15'),
(31,11,106,1,'2023-10-01'),
(32,12,107,2,'2023-10-05'),
(33,13,108,3,'2023-10-10'),
(34,14,109,1,'2023-10-12'),
(35,15,110,2,'2023-11-01'),
(36,16,101,1,'2023-11-05'),
(37,17,102,2,'2023-11-10'),
(38,18,103,1,'2023-11-15'),
(39,19,104,1,'2023-12-01'),
(40,20,105,3,'2023-12-05');

drop view total_revenue;
create view total_revenue as 
select o.customer_id,sum(o.quantity*p.price) as revenue from 
orders o join products p on
p.product_id=o.product_id group by customer_id;

select revenue from total_revenue;
