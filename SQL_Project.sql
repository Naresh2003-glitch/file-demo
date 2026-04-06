use test; 

## I am using it for disabled sql_safe_mode:
-- SET SQL_SAFE_UPDATES = 0; 

## for 10 rows:
-- select * from retail_sales 
-- limit 10;

## Count of retail_sales:
-- select count(*) from retail_sales;

## Finding null values:
-- select * from retail_sales
-- where 
-- sale_date is null
-- or 
-- sale_time is null
-- or 
-- customer_id is null
-- or 
-- gender is null
-- or 
-- category is null
-- or
-- quantiy is null
-- or 
-- price_per_unit is null
-- or 
-- cogs is null
-- or 
-- total_sale is null;

## Deleting null values:

-- delete from retail_sales
-- where 
-- sale_date is null
-- or 
-- sale_time is null
-- or 
-- customer_id is null
-- or 
-- gender is null
-- or 
-- category is null
-- or
-- quantiy is null
-- or 
-- price_per_unit is null
-- or 
-- cogs is null
-- or 
-- total_sale is null;

## Data Exploration

# How many sales we have ?
-- select count(*) as total_sale from retail_sales;

# How many customers we have ?
-- select count(distinct customer_id) as total_sale from retail_sales;

-- select distinct category from retail_sales;

## Data Analysis %& Business key Problems & Answer

-- Q.1 Write a query t retrieve all columns for sales made in "05-11-2022";
-- select * from retail_sales 
-- where sale_date = "05-11-2022";

-- Q.2. Write a query to retrive all transaction where the category is "Clothing" and the quantity sold is more than 10 in the month of nov-2022;
-- select * from retail_sales
-- where category = "Clothing"
-- and quantiy > 10
-- and sale_date >= '2022-11-01'
-- and sale_date < '2022-12-01';

-- Q.3. Write a SQL query to calculate the total sales (total_sale) for each category.

-- select distinct category, sum(total_sale) as total_sales from retail_sales
-- group by category
-- order by total_sales;

-- Q.4. Write a query to find avg age of customer who perchased items from "Beauty" category:

-- select category, avg(age) as average_age from retail_sales
-- where category = "Beauty"
-- order by avg(age);

-- Q.5. Write a query to find transactions where the total_sale is grater than 1000:

-- select * from retail_sales
-- where total_sale > 1000;

-- Q.6. Write a query to find the total number of transcation (transcation_id) made by each grater in each category

-- select category, gender, count(*) as total_trans from retail_sales
-- group by category, gender;

-- Q.7. Write a query to calculate the avg sale for each month. Find out best selling month in each year

-- select year, month,avg_sale from
-- (
-- select
-- extract(year from sale_date) as year,
-- extract(month from sale_date) as month,
-- avg(total_sale) as avg_sale,
-- rank()over(partition by extract(year from sale_date)order by avg(total_sale)desc) as rank_
-- from retail_sales
-- group by 1, 2 ) as t1
-- where rank_ =1;

-- Q.8. Write a query to find the top 5 customer based on the higest total sales 
-- select customer_id, sum(total_sale) as total_sale
-- from retail_sales
-- group by customer_id
-- order by total_sale desc
-- limit 5;

-- Q.9. Write a query to find the number of unique customer who purchased items from each category.
-- select category, count(distinct customer_id) as count_unique 
-- from retail_sales
-- group by category;

-- Q.10. Write a query to create each shift and number of order (Example morning <12, Afternoon 12 & 17, Evening >17).

-- with hourly_sale
-- as
-- (
-- select *,
-- case 
-- when extract(hour from sale_time) < 12 then "Morning" 
-- when extract(hour from sale_time)  between 12 and 17 then "Afternoor"
-- else "Evening"
-- end as Shift
-- from retail_sales
-- )
-- select Shift, count(*) as total_orders
-- from hourly_sale
-- group by Shift;

## END OF PROJECT ## 



select * from retail_sales;
