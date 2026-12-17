# Retail-Sales-Analysis
Retail Sales Analysis Using Microsoft SQL Server
## Project Overview
This project analyzes retail transaction data using Microsoft SQL
Server. The analysis explores sales performance, product categories,
customer purchasing patterns, monthly revenue, and transaction timing.

SQL is used to inspect the dataset, clean selected data-quality issues,
summarize transactions, and answer practical business questions that can
support business discussions and planning.

## Project Objectives
- Inspect the structure and completeness of the retail sales dataset.
- Identify records with missing information and remove incomplete
  rows.
- Standardize gender values.
- Measure sales and transaction activity by product category and
  customer group.
- Identify high-value transactions and top-spending customers.
- Find the best-selling month in each year.
- Summarize transaction activity by time-of-day shift.
- 
## Tools & Technologies
- Microsoft SQL Server --- database management and SQL analysis.
- SQL --- data cleaning, filtering, aggregation, date analysis,
  and business querying.
  
## Dataset Description
The project uses a retail transaction dataset imported into a SQL Server
table named Retail_Sales. Each row represents a sales transaction
identified by a transaction ID.
## Dataset summary
  Attribute                                                                        Details
  Original records                                                                   2,000
Columns                                                                               11
Records after removing rows with missing values                                    1,997
Unique customers in the original dataset                                             155
Date range                                          January 1, 2022 -- December 31, 2023
Product categories                                         Clothing, Electronics, Beauty
Columns
  Column                              Description
  transactions_id                   Unique identifier for each
transaction

  sale_date                         Date on which the transaction took
place

  sale_time                         Time at which the transaction took
place

  customer_id                       Identifier for the customer

  gender                            Customer gender; M and F values
are standardized to Male and
Female

  age                               Customer age, where available

  category                          Product category

  price_per_unit                    Price charged for one unit

  quantiy                           Number of units recorded in the
transaction in the source CSV

  cogs                              Cost of goods sold
total_sale                        Total sale amount recorded for the
transaction
Column-name note: The source CSV spells the quantity column as
quantiy. The project report refers to it as quantity. Use the column
name that exists in the imported SQL Server table, or rename it
consistently during import.
## Data Cleaning
The cleaning process documented in the project includes:
1. Checking missing values: Queried the selected transaction,
   customer, product, and sales fields to identify rows containing
   NULL values.
2. Removing incomplete records: Deleted rows containing NULL
   values in the selected fields. The dataset contains 2,000 original
   records and 1,997 records after this cleaning step.
3. Standardizing gender values: Updated M to Male and F to
   Female.
4. Verifying the cleaned data: Retrieved the table records after
   the cleaning operations.
## SQL Concepts Used
The project demonstrates the following SQL concepts:
- SELECT and DISTINCT
- WHERE with multiple conditions
- AND
- ORDER BY
- GROUP BY
- Aggregate functions: SUM(), COUNT(), and AVG()
- ROUND()
- COUNT(DISTINCT ...)
- CASE expressions
- Common Table Expressions (CTEs)
- Window functions: RANK()
- PARTITION BY
- Date functions: YEAR() and MONTH()
- IS NULL
- UPDATE and DELETE
- 
## Business Questions & SQL Analysis
The project answers the following 10 business questions:
                       No. Business question     Analysis performed

                         1 What were the sales   Retrieved all
                           transactions on       transaction records
                           November 5, 2022?     for the specified
                                                 date.

                         2 Which Clothing        Filtered Clothing
                           transactions had      transactions by
                           quantities greater    quantity and date.
                           than 2 during         
                           November 2022?        

                         3 What are the sales    Aggregated sales and
                           revenue and           transaction counts by
                           transaction counts    category.
                           for each category?    

                         4 What is the average   Calculated the
                           age of customers      average recorded age
                           purchasing Beauty     for Beauty
                           products?             transactions.

                         5 Which transactions    Filtered and sorted
                           had total sales       high-value
                           greater than 1,000?   transactions.

                         6 How many transactions Grouped transaction
                           were recorded by      counts by gender and
                           gender and category?  product category.

                         7 What was the          Aggregated monthly
                           best-selling month in sales and used a
                           each year?            ranking function to
                                                 identify the top
                                                 month per year.

                         8 Who are the top 5     Calculated customer
                           customers by total    spending and returned
                           sales?                the five highest
                                                 totals.

                         9 How many unique       Counted distinct
                           customers purchased   customers within each
                           from each category?   product category.

                        10 How many transactions Classified
                           occurred during       transactions by time
                           Morning, Afternoon,   and counted activity
                           and Evening shifts?   in each shift.

Time-of-day definitions
- Morning: Before 12:00 PM
- Afternoon: 12:00 PM to before 6:00 PM
- Evening: 6:00 PM onwards
## Key Findings
The following findings are reported in the SQL project report.
1. Sales performance by category
  Category        Sales revenue   Transaction count
  Electronics           313,810                 684
Clothing              311,070                 701
Beauty                286,840                 612

Electronics generated the highest total sales, followed by Clothing and
Beauty. Clothing recorded the highest transaction count.
2. Beauty customer demographics
- The average age of customers purchasing Beauty products was 40
  years (rounded to two decimal places in the SQL result).
3. Top 5 customers by total sales
Customer ID   Total spending

          3           38,440
          1           30,750
          5           30,405
          2           25,295
          4           23,580
Customer ID 3 recorded the highest total purchases among the customers
shown.
4. Best-selling month in each year
Year Best-selling month     Total sales

2022 December                    72,880
2023 December                    69,145
December was the highest-sales month in both years shown in the query
results, suggesting a recurring year-end sales pattern in the available
data.
5. Transactions by time of day
  Shift         Transactions
  Evening              1,062
Morning                558
Afternoon              377

The Evening shift recorded the highest transaction count.
6. Unique customers by category
  Category        Unique customers
  Clothing                     149
Electronics                  144
Beauty                       141

Clothing had the highest number of unique customers among the three
categories.
7. Gender-based transaction patterns
  Gender   Category        Transactions
  Female   Beauty                   316
Male     Beauty                   296
Female   Electronics              354
Male     Electronics              330
Female   Clothing                 348
Male     Clothing                 353

Female customers recorded the highest transaction count in Electronics,
while male customers recorded the highest transaction count in Clothing.

## Business Value
The analysis can support several business activities:
1. Sales decisions: Category-level sales comparisons help
   management understand which product categories contribute most to
   sales.
2. Marketing: Customer demographics and category-level purchasing
   patterns can inform more relevant marketing campaigns.
3. Customer retention: Identifying high-spending customers can
   support loyalty programs and targeted offers.
4. Seasonal planning: The December sales pattern can prompt further
   investigation of year-end promotions and inventory preparation.
5. Operational planning: Higher evening transaction activity can
   help management assess staffing and checkout requirements during
   busy periods.
6. Customer reach: Comparing unique customers across categories can
   reveal opportunities to attract more customers to categories with
   lower reach.
7. Data-driven decisions: SQL provides a structured way to filter,
   aggregate, and analyze transaction data for business discussions.
   
## Conclusion
This project demonstrates the use of Microsoft SQL Server to clean,
organize, and analyze retail transaction data. The analysis provides
insights into product category performance, customer demographics,
high-spending customers, monthly sales trends, and transaction activity
throughout the day.

These findings can support marketing, customer-retention, inventory, and
operational planning. Further analysis would be needed to confirm the
reasons behind the observed patterns and determine their impact on
profitability.
