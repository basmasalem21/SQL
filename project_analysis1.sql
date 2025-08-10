-- create database Project1

create database Project1;

--  ######################################################################################################################################


-- create table Sales


create table Sales (


    transactions_id	int  ,
    sale_date  date ,
	sale_time	time,
    customer_id	  int  ,
    gender	   varchar(6)  ,
    age	int ,
    category   varchar(11) ,
	quantiy     int  ,
	price_per_unit   int   ,
	cogs	float    ,
    total_sale  int  
);


--  ######################################################################################################################################


-- first 10 rows of table
select * from Sales limit 10;



--  ######################################################################################################################################



-- HOW MANY SALES WE HAVE?
select count(*) from Sales;



--  ######################################################################################################################################



-- number of null values in transactions_id
select count(*) from Sales 
where transactions_id is NULL;


--  ######################################################################################################################################



-- ALL NULL values in TABLE
DELETE  from Sales 
where 
transactions_id is NULL
or 
sale_date is NULL
or
 sale_time is NULL 
or 
customer_id is NULL
or
 gender is NULL 
or 
age is NULL
or 
 category is NULL 
or
 quantiy is NULL 
or
 price_per_unit is NULL
or 
cogs is NULL
or 
total_sale is NULL;


--  ######################################################################################################################################


-- HOW MANY CUSTOMERS WE HAVE

SELECT count(DISTINCT(customer_id)) FROM Sales;

--  ######################################################################################################################################



-- HOW MANY CATEGORIES WE HAVE AND DISPLAYING THEM

SELECT count(DISTINCT(category)) FROM Sales;

SELECT DISTINCT(category) FROM Sales;

--  ######################################################################################################################################


-- Write a SQL query to retrieve all columns for sales made on '2022-11-05:

SELECT * FROM Sales 
WHERE sale_date = "2022-11-05";



--  ######################################################################################################################################




-- Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is 4 or  more than 4 in the month of Nov-2022:

SELECT * from Sales 
where category = "Clothing"
and 
quantiy >= 4
and 
DATE_FORMAT (sale_date,"%Y-%M") = "2022-November";


--  ######################################################################################################################################



-- Write a SQL query to calculate the total sales (total_sale) for each category.:


select category,sum(total_sale) as total_sum , count(*) as number_orders
from Sales 
group by category;

--  ######################################################################################################################################




-- Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.:

select category ,round(avg(age)) as average_age
from Sales
where category="Beauty";

-- Write a SQL query to find all transactions where the total_sale is greater than 1000.:

select * from Sales where total_sale >1000;


--  ######################################################################################################################################


-- Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.:

select gender,category ,count(distinct transactions_id)
from Sales 
group by gender,category;


--  ######################################################################################################################################


-- Write a SQL query to calculate the average sale for each month. Find out best selling month in each year:

with s
as(
select extract(year from sale_date ) as year ,

extract(month from sale_date ) as month,
 avg(total_sale) as average_sale,
 rank() over (order by avg(total_sale)desc) as ranky

from Sales 
group by year,month
)
select year,month,ranky from s where ranky=2;


--  ######################################################################################################################################



-- Write a SQL query to find the top 5 customers based on the highest total sales **:

select customer_id ,sum(total_sale) as total_sales
from Sales 
group by customer_id
order by total_sales desc

limit 5;



--  ######################################################################################################################################



-- Write a SQL query to find the number of unique customers who purchased items from each category.:

select category, count(distinct(customer_id))

from Sales
group by category;


--  ######################################################################################################################################


-- Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17):


with times_orders
as (
select *  ,
case 
when extract(hour from sale_time) <12  then "Morning"
 
when extract(hour from sale_time) between 12 and 17 then "Afternoon"
else "Evening"
 
 end 
 as shift
from Sales )

select shift , count(customer_id)
from times_orders
group by shift ;








