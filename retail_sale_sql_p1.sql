create database sql_project_p2;
use sql_project_p2;
drop table if exists retail_sales;
create table retail_sales(
	transactions_id int primary key,	
    sale_date date,
    sale_time time,
	customer_id int,
	gender varchar(10),
	age int,
	category varchar(25),	
    quantiy int,
	price_per_unit int ,
	cogs int,
	total_sale int

         );
select * from  retail_sales;        
select count(*)
from retail_sales;


--- -data cleaning

select * from  retail_sales
where transactions_id is null
or sale_date is null
or sale_time is null
or customer_id is null 
 or gender is null 
or age  is null 
or category is null   
or quantiy is null 
or cogs is null 
or total_sale is null  ;

SET SQL_SAFE_UPDATES = 0;

delete from retail_sales
where transactions_id is null
or sale_date is null
or sale_time is null
or customer_id is null 
 or gender is null 
or age  is null 
or category is null   
or quantiy is null 
or cogs is null 
or total_sale is null  ;






-- data exploration

-- how many sales we have
select count(*) as total_sale from retail_sales;

-- how many unique customer we have 
select count(distinct customer_id ) as total_sale from retail_sales;


select distinct category   from retail_sales;


-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
select * from 
retail_sales
where sale_date='2022-11-05'
;

-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.

select category,sum(total_sale),
count(*)
from retail_sales
group by 1;

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.

select round(avg(age),2) from retail_sales
where category='beauty';

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
select * from retail_sales
where total_sale>1000;


-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
select category,gender,count(*) as total_trans
from retail_sales
group by  category,gender
order by 1;

-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year;

-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales ;

-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

select * from retail_sales;
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales ;
select customer_id,sum(total_sale) as total_sales
from retail_sales
group by 1
order by 2 desc
limit 5;


-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category;
select category, count(distinct customer_id)
from retail_sales
group by category ;



-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)
with hourly_sale
as(
select *,case
when extract(hour from sale_time)<12 then 'morning'
when extract(hour from sale_time) between 12 and 17 then 'afternoon'
else 'evening'
end as shift 
from retail_sales)
select shift,count(*)
as total_orders
from hourly_sale
group by shift;


-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year;
select year, month,avg_sale from(
    select extract(year from sale_date)as year,
extract(month from sale_date) as month,
avg(total_sale) as avg_sale,
RANK() over(partition by extract(year from sale_date) order by avg(total_sale) desc) as ran
from retail_sales
group by 1,2)as t1
where ran=1
-- order by 1,3 desc;

-- end of project






