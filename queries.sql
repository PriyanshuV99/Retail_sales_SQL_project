create table retail_sales(
  transactions_id int primary key,
  sale_date	date,
  sale_time	time,
  customer_id int,
  gender	varchar(10),
  age	int,
  category	varchar(15),
  quantiy	int,
  price_per_unit float,
  cogs	float,
  total_sale float
);

select * from retail_sales;

select count(*) from retail_sales;

-- checking the null values 
select * from retail_sales
where transactions_id is NULL
  or
  sale_date is null
  or
  sale_time is null
  or
  customer_id is null
  or 
  gender is null
  or 
  age is null 
  or 
  category is null
  or 
  quantiy is null
  or
  price_per_unit is null
  or 
  cogs is null
  or
  total_sale is null;

 -- Delete the null values 

 delete from retail_sales
 where transactions_id is NULL
  or
  sale_date is null
  or
  sale_time is null
  or
  customer_id is null
  or 
  gender is null
  or 
  age is null 
  or 
  category is null
  or 
  quantiy is null
  or
  price_per_unit is null
  or 
  cogs is null
  or
  total_sale is null;

  -- how many total_sales we have 
  select count(*) as total_sales from retail_sales;

  -- how many unique customers we have
 select count(Distinct customer_id) as total_customers from retail_sales;

-- how many category we have 
select distinct category from retail_sales;

-- data analysis 
-- check which customers purchase on date - 2022-11-05

select * from retail_sales
where sale_date = '2022-11-05';

select * from retail_sales
where sale_date = '2022-11-05' and category = 'Clothing';

-- Find the customers whcih have category = clothing, sales date is november 2022 and quantiy is more than 4 
select * from retail_sales
where to_char(sale_date, 'YYYY-MM')= '2022-11' and category = 'Clothing' and quantiy >= 4;

--  Query to find total_sales for each category
select category ,sum(total_sale) as total_sales , count(*) as net_orders
from retail_sales 
group by category;

-- query to find average age of customers who purchase product 'beauty' category

select gender,avg(age) as average_age
from retail_sales
where category = 'Beauty'
group by gender;

-- write a sql query to find out the total_sales is greator than 1000
select * from retail_sales
where total_sale >= 1000;

-- find the total number of transaction made by eah category and gender 

select category, gender,count(*) as total from retail_sales
group by category , gender 


--find out the avg sale for each month and also find out the best selling month 

select Extract(year from sale_date) as year,avg(total_sale) as average_sales from retail_sales
group by sale_date 
order by average_sales DESC;

-- find out the top 3 customers based on total_sales

select customer_id,
sum(total_sale) as total
from retail_sales
group by customer_id 
order by total DESC
limit 3;

-- write a sql query to find out the unique customers who purchase item from each category

select count(distinct customer_id) as distinct_customers, category
from retail_sales 
group by category;

--- write a sql query to find out the time hrs > 12 and between 12 and 17 as 'afternoon'

select sale_time,
 CASE 
     WHEN EXTRACT(hours from sale_time) > 12  THEN 'Morning' 
	 WHEN EXTRACT(hours from sale_time) BETWEEN 12 AND 17 THEN 'Afternoon' 
	 ELSE 'Evening'
	 END AS SHIFT
from retail_sales;

-- end of project

