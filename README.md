# Mobile_Tech_SQL
SQL-based analysis of MobileTech Retailer's cellphone sales database using a star-schema model. Answers 10 business questions covering geographic performance, product pricing, customer spending, sales trends, and manufacturer performance to support data-driven business decisions.
# Mobile Tech Retailers – SQL Analysis

## About the Project
MobileTech Retailers is a US cellphone distributor and retail chain that sells brands like Samsung, Apple, Nokia and Motorola. In this project, I use SQL to answer 10 business questions from its sales data.


| Table | What it stores |
|---|---|
| FACT_TRANSACTIONS | Every sale: model, customer, location, date, price, quantity |
| DIM_MANUFACTURER | Phone brands |
| DIM_MODEL | Phone models and unit price |
| DIM_CUSTOMER | Customer details |
| DIM_LOCATION | Zip code, city, state, country |
| DIM_DATE | Date, month, quarter, year |

## Business Questions
1. Which states have customers who bought cellphones since 2005?
2. Which US state sells the most Samsung phones?
3. How many transactions does each model have, by zip code and state?
4. Which is the cheapest phone model, and what is its price?
5. What is the average price of each model from the top 5 manufacturers (by units sold)?
6. Which customers had an average spend above $500 in 2009?
7. Which models were in the top 5 by units sold in 2008, 2009 and 2010?
8. Which manufacturer ranked second in sales revenue in 2009 and in 2010?
9. Which manufacturers had sales in 2010 but none in 2009?
10. For the top 100 customers, what is their yearly average spend, average quantity and year-over-year change?

## Files
- `MOBILE_TECH SOLUTIONS.sql` – SQL queries for all 10 questions
- `DIM_CUSTOMER.csv` - Stores customer profile information
- `DIM_DATE.csv` - Stores date dimension for time-based analysis
- `DIM_LOCATION.csv` - Stores geographic information for each transaction
- `DIM_MANUFACTURER.csv` - Stores details of all phone manufacturers
- `DIM_MODEL.csv` - Stores details of all phone models
- `FACT_TRANSACTIONS.csv` - Central fact table recording every sales transaction
- `Mobile Tech Retailers_Project.pdf` - Documentation of the Project

## Skills Used
SQL, joins, aggregations, subqueries, window functions, star schema
