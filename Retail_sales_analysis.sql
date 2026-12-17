use Retail_sales_analysis;

select * from Retail_Sales;

select count(transactions_id) from Retail_sales;

-- Checking for null values
select *
from Retail_Sales
where transactions_id is null
      or sale_date is null
      or sale_time is null
      or customer_id is null
      or gender is null
      or age is null
      or category is null
      or price_per_unit is null
      or quantiy is null
      or cogs is null
      or total_sale is null;

-- Delete rows containing null values
Delete 
FROM Retail_Sales
where transactions_id is null
      or sale_date is null
      or sale_time is null
      or customer_id is null
      or gender is null
      or age is null
      or category is null
      or price_per_unit is null
      or quantiy is null
      or cogs is null
      or total_sale is null;

select count(*) from Retail_Sales;

-- Replace M with male and F with female
select distinct gender
from Retail_Sales;

update Retail_Sales
set gender = 'Male'
where gender = 'M';

update Retail_Sales
set gender = 'Female'
where gender = 'F';

select distinct gender 
from Retail_Sales;

-- Verify cleaned data
select * from Retail_Sales;

-- DATA ANALYSIS AND BUSINESS QUESTIONS
-- 1. Retrive all column for sales made on 5 nov 2022.
select *
from Retail_Sales
where sale_date = '2022-11-05';

--2.Identify Clothing transactions with quantities greater than 2during November 2022.
select *
from Retail_Sales
where category = 'Clothing'
      and quantiy >2
      and sale_date < '2022-12-01'
      and sale_date >='2022-11-01'
order by quantiy asc;

-- 3.Calculate total sales revenue and transaction counts for each category.
select category,
       sum(total_sale) as sales_revenue,
       count(transactions_id)as catogory_wise_transaction
from Retail_Sales
group by category;

--4.Calculate the average age of customers purchasing Beauty products.
select 
  round(avg(age),2) as avg_age
from Retail_Sales
where category ='Beauty';

-- 5.Identify transactions with sales exceeding 1,000.
select *
from Retail_Sales
where total_sale >1000
order by total_sale ;

-- 6.Compare transaction counts by gender and product category.
select gender, category,
       count(transactions_id) as total_transictions
from Retail_Sales
group by category, gender;

-- 7.Calculate total monthly sales for each year
--.Identify the best-selling month in each year based on total revenue.
with Monthly_sales as(
 select 
   year (sale_date) as Year,
   month( sale_date) as Month,
   sum(total_sale) as total_sale,
   rank() over(partition by year (sale_date) 
   order by sum(total_sale) desc) as rnk
 from retail_sales
 group by year (sale_date),month( sale_date))

select * from Monthly_sales
where rnk = 1;

--8.Top 5 customers with the highest total spending.
select top 5 customer_id,
       sum(total_sale) as total_spending
from Retail_Sales
group by  customer_id
order by total_spending desc;

-- 9.Calculate the number of unique customers purchasing from each category.
select category,
       count(distinct(customer_id)) as customer_count
from Retail_Sales
group by category
order by customer_count desc;

--10.Analyze transaction counts across Morning, Afternoon, and Evening shifts. 
-- Shifts : Morning before 12 pm, Afternoon 12 pm to 6 pm , evening after 6 pm
with shifts_sales as(
select 
   case
     when sale_time < '12:00:00' then 'Morning'
     when sale_time < '18:00:00' then 'Afternoon'
     else 'Evening'
     end as shifts
 from Retail_Sales
 )
 select shifts,
        count(*)  as Total_orders
from shifts_sales
group by shifts
order by Total_orders desc;


