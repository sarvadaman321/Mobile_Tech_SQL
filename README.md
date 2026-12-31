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
1. Which states have active customers who have purchased cellphones since 2005?
<img width="133" height="191" alt="image" src="https://github.com/user-attachments/assets/5adaf2a2-b4ee-4850-81ec-e47acda0d64c" />

2. Which US state records the highest volume of Samsung cellphone sales?
3. How many transactions have been made for each phone model, broken down by zip code and state?
4. Which cellphone model is the most affordable and what is its unit price?
5. What is the average selling price per model among the top 5 manufacturers by total units sold?
6. Which customers had an average spend above $500 in the year 2009, and what was their average spend?
7. Were there any phone models that consistently ranked in the top 5 by units sold across 2008, 2009, and 2010?
8. Which manufacturer ranked second in total sales revenue in 2009, and which ranked second in 2010?
9. Which manufacturers were active in 2010 but had no recorded sales in 2009?
10. For the top 100 customers by lifetime spend, what is their average annual spend, average quantity per year, and how has their spend changed year-over-year as a percentage?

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
