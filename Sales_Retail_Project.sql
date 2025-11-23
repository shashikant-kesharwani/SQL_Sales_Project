##Create_Database
create database SQL_Sales_Project;
use SQL_sales_project;
show tables;

##Create Customers Table
Create table customers(customer_id int unique, name varchar(30), age int, city text);

##Create Products table
create table Products(product_id int unique, product_name varchar(30), category varchar(30),price bigint);

##Create Orders Table
create table orders(order_id int unique, customer_id varchar(30),order_date date);

##Create Sales table
create table sales(sale_id int ,order_id int,product_id int ,foreign key(order_id) references orders(order_id),
foreign key(product_id) references products(product_id), quantity int);

##Import data from customers.csv file
load data infile 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/customers.csv' into table customers fields terminated by ',' enclosed by '"' lines terminated by '\n' ignore 1 rows;

##Import data from products.csv file
load data infile 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/products.csv' into table products fields terminated by ',' enclosed by '"' lines terminated by '\n' ignore 1 rows;

##Import data from orders.csv file
load data infile 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/orders.csv' into table orders fields terminated by ',' enclosed by '"' lines terminated by '\n' ignore 1 rows;

##Import data from sales.csv file
load data infile 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/sales.csv' into table sales fields terminated by ',' enclosed by '"' lines terminated by '\n' ignore 1 rows;

#### Data Cleaning
Select * from customers where customer_id is null ;
delete from sales where quantity <=0 ;

#### Exploratory Data Analysis (EDA)
select count(*) as Total_rows from sales;
select category, count(*) from products group by category;

#### Total Sales Revenue
select sum(p.price*s.quantity) as Total_revenue from sales s join products p on s.product_id = p.product_id;

#### Best Selling Product
select p.product_name , sum(s.quantity) as Total_sold from sales s join products p on s.product_id = p.product_id 
group by p.product_name order by Total_sold limit 1;

#### Top 5 Customers by Revenue
select c.name, sum(p.price*s.quantity) as Revenue 
from sales s join products p on s.product_id = p.product_id
join orders o on s.order_id = o.order_id
join customers c on o.customer_id = c.customer_id
group by c.name
order by revenue desc
limit 5;  

#### Monthly Sales Trend
select date_format(order_date , '%Y-%m') as Month,
sum(p.price*s.quantity) as Monthly_Sales
from sales s join orders o on s.order_id = o.order_id
join products p on s.product_id = s.product_id
group by month
order by month;

#### Category Wise Revenue
select category, sum(price*quantity) as Revenue 
from sales join products using(product_id) 
group by category;







