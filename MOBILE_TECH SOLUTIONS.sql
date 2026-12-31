CREATE DATABASE MOBILE_TECH;
USE MOBILE_TECH;
SELECT * FROM DIM_CUSTOMER;
SELECT * FROM DIM_DATE;
SELECT * FROM DIM_LOCATION;
SELECT * FROM DIM_MANUFACTURER;
SELECT * FROM DIM_MODEL;
SELECT * FROM FACT_TRANSACTIONS;

/*
Q-1 Which states have active customers who have purchased cellphones since 2005?
--  Identify geographic markets where MobileTech has had sustained sales presence to guide regional expansion strategy.
*/

SELECT L.STATE
FROM FACT_TRANSACTIONS AS F
JOIN DIM_LOCATION AS L
ON L.IDLOCATION = F.IDLOCATION
WHERE YEAR(`DATE`) >= 2005
GROUP BY L.STATE;

/*
Q-2 Which US state records the highest volume of Samsung cellphone sales? 
--  Pinpoint Samsung's strongest regional market to optimize inventory allocation and targeted promotions. 
*/

SELECT L.STATE, SUM(F.QUANTITY) AS UNITS_SOLD
FROM FACT_TRANSACTIONS AS F
JOIN DIM_LOCATION AS L
   ON L.IDLOCATION = F.IDLOCATION
JOIN DIM_MODEL AS MO
   ON F.IDMODEL = MO.IDMODEL
JOIN DIM_MANUFACTURER AS M
   ON MO.IDMANUFACTURER = M.IDMANUFACTURER   
WHERE L.COUNTRY = 'US' AND M.MANUFACTURER_NAME = 'SAMSUNG'
GROUP BY L.STATE
ORDER BY UNITS_SOLD DESC
LIMIT 1;

/*
Q-3 How many transactions have been made for each phone model, broken down by zip code and state? 
-- 	Enable hyper-local demand planning so the supply chain team can stock the right models in the right locations. 
*/

SELECT COUNT(*) AS TRANSACTION_COUNT, M.MODEL_NAME, L.ZIPCODE, L.STATE
FROM DIM_MODEL AS M
JOIN FACT_TRANSACTIONS AS F
	ON M.IDMODEL = F.IDMODEL
JOIN DIM_LOCATION AS L
	ON F.IDLOCATION = L.IDLOCATION
GROUP BY M.IDMODEL, M.MODEL_NAME, L.ZIPCODE, L.STATE;

/*
Q-4 Which cellphone model is the most affordable and what is its unit price? 
--  Understand the entry-level price point in the portfolio to position budget-friendly campaigns for price-sensitive customers.
*/

SELECT MODEL_NAME, UNIT_PRICE
FROM DIM_MODEL
ORDER BY UNIT_PRICE ASC
LIMIT 1;

/*
Q-5 What is the average selling price per model among the top 5 manufacturers by total units sold? 
--  Benchmark pricing across high-volume manufacturers to assess margin health and identify premium 
	vs. volume-driven brands.
*/

WITH top_manufacturers AS (
    SELECT M.IdManufacturer, M.Manufacturer_Name
    FROM FACT_TRANSACTIONS AS F
    JOIN DIM_MODEL AS MO ON F.IdModel = MO.IdModel
    JOIN DIM_MANUFACTURER AS M ON MO.IdManufacturer = M.IdManufacturer
    GROUP BY M.IdManufacturer, M.Manufacturer_Name
    ORDER BY SUM(F.Quantity) DESC
    LIMIT 5
)
SELECT TM.Manufacturer_Name, MO.Model_Name,
       ROUND(SUM(F.TotalPrice) / NULLIF(SUM(F.Quantity),0), 2) AS avg_selling_price_per_unit
FROM top_manufacturers AS TM
JOIN DIM_MODEL AS MO ON TM.IdManufacturer = MO.IdManufacturer
JOIN FACT_TRANSACTIONS AS F ON F.IdModel = MO.IdModel
GROUP BY TM.IdManufacturer, TM.Manufacturer_Name, MO.IdModel, MO.Model_Name
ORDER BY TM.Manufacturer_Name, MO.Model_Name;

/*
Q-6 Which customers had an average spend above $500 in the year 2009, and what was 
	their average spend? 
--  Identify high-value customer segments from 2009 for loyalty programme targeting and 
	personalized retention offers.
*/

SELECT IDCUSTOMER, ROUND(AVG(TOTALPRICE),2) AS AVG_SPEND
FROM FACT_TRANSACTIONS
WHERE YEAR(`DATE`) = 2009
GROUP BY IDCUSTOMER
HAVING ROUND(AVG(TOTALPRICE),2) > 500;

/*
Q-7 Were there any phone models that consistently ranked in the top 5 by units sold 
	across 2008, 2009, and 2010? 
--  Discover evergreen bestsellers that maintained sustained demand over three 
	consecutive years to anchor procurement decisions. 
*/

WITH MODEL_RANK
AS (
	SELECT IDMODEL, YEAR(`DATE`) AS SALES_YEAR, SUM(QUANTITY) AS TOTAL_UNITS_SOLD,
     		ROW_NUMBER() OVER(PARTITION BY YEAR(`DATE`) ORDER BY SUM(QUANTITY) DESC) AS RANK_
	FROM FACT_TRANSACTIONS
	WHERE YEAR(`DATE`) IN (2008, 2009, 2010)
	GROUP BY IDMODEL, YEAR(`DATE`)
	)
    SELECT IDMODEL, SALES_YEAR, TOTAL_UNITS_SOLD, RANK_
    FROM MODEL_RANK
    WHERE RANK_ <= 5;

/*
Q-8 Which manufacturer ranked second in total sales revenue in 2009, and which ranked 
	second in 2010? 
-- 	Track shifts in the competitive manufacturer landscape year-over-year to renegotiate 
	supplier agreements strategically. 
*/

WITH RANKING_MANUFACTURER
AS (
SELECT  M.MANUFACTURER_NAME, YEAR(`DATE`) AS YEAR_, SUM(TOTALPRICE) AS TOTAL_SALES_REVENUE,
		DENSE_RANK () OVER (PARTITION BY YEAR(`DATE`) ORDER BY SUM(TOTALPRICE) DESC) AS RANKING
FROM FACT_TRANSACTIONS AS F
JOIN DIM_MODEL AS MO
	ON F.IDMODEL = MO.IDMODEL
JOIN DIM_MANUFACTURER AS M
	ON MO.IDMANUFACTURER = M.IDMANUFACTURER
WHERE YEAR(`DATE`) IN (2009,2010)
GROUP BY M.MANUFACTURER_NAME, YEAR(`DATE`)
	)
SELECT  MANUFACTURER_NAME, YEAR_, TOTAL_SALES_REVENUE, RANKING
FROM RANKING_MANUFACTURER
WHERE RANKING = 2;

/*
Q-9 Which manufacturers were active in 2010 but had no recorded sales in 2009? 
--	Flag newly onboarded or re-entering manufacturers in 2010 to evaluate their 
	market contribution and partnership potential. 
*/

SELECT M.MANUFACTURER_NAME
FROM FACT_TRANSACTIONS AS F
JOIN DIM_MODEL AS MO
ON F.IDMODEL = MO.IDMODEL
JOIN DIM_MANUFACTURER AS M
ON MO.IDMANUFACTURER = M.IDMANUFACTURER
WHERE YEAR (F.`DATE`) IN (2009,2010)
GROUP BY M.IdManufacturer, M.MANUFACTURER_NAME
HAVING  SUM( CASE WHEN YEAR (F.`DATE`) = 2010 THEN 1 ELSE 0 END) > 0
	AND	SUM( CASE WHEN YEAR (F.`DATE`) = 2009 THEN 1 ELSE 0 END) = 0;

-- THERE ARE NO SUCH MANUFACTURERS WHO WERE ACTIVE IN 2010 AND INACTIVE IN 2009
   
/*
Q-10 For the top 100 customers by lifetime spend, what is their average annual spend, 
	 average quantity per year, and how has their spend changed year-over-year as a percentage? 
--   Monitor the spending trajectory of MobileTech's most valuable customers to 
	 proactively detect churn risk or upsell opportunities.  
*/

WITH TOP_CUST
AS (SELECT IDCUSTOMER,
		   SUM(TOTALPRICE) AS LIFETIME_SPEND, 
		   SUM(QUANTITY) AS LIFETIME_QTY,
           COUNT(DISTINCT YEAR(`DATE`)) AS PURCHASE_YEARS
	FROM FACT_TRANSACTIONS
    GROUP BY IDCUSTOMER
    ORDER BY LIFETIME_SPEND DESC
    LIMIT 100
	)
    
    SELECT IDCUSTOMER,
		   ROUND(LIFETIME_SPEND / PURCHASE_YEARS,2) AS AVG_ANNUAL_SPEND,
		   ROUND(LIFETIME_QTY / PURCHASE_YEARS,2) AS AVG_QTY_PER_YEAR
    FROM TOP_CUST
    ORDER BY LIFETIME_SPEND DESC;

##################################################################
    
WITH top_cust AS (
    SELECT
        IdCustomer,
        SUM(TotalPrice) AS lifetime_spend,
        SUM(Quantity) AS lifetime_qty,
        COUNT(DISTINCT YEAR(`Date`)) AS purchase_years
    FROM FACT_TRANSACTIONS
    GROUP BY IdCustomer
    ORDER BY lifetime_spend DESC
    LIMIT 100
),
yearly_spend AS (
    SELECT
        F.IdCustomer,
        YEAR(F.`Date`) AS sales_year,
        SUM(F.TotalPrice) AS annual_spend
    FROM FACT_TRANSACTIONS AS F
    JOIN top_cust AS T
        ON F.IdCustomer = T.IdCustomer
    GROUP BY F.IdCustomer, YEAR(F.`Date`)
),
yearly_change AS (
    SELECT
        IdCustomer,
        sales_year,
        annual_spend,
        LAG(annual_spend) OVER (
            PARTITION BY IdCustomer
            ORDER BY sales_year
        ) AS previous_year_spend
    FROM yearly_spend
)
SELECT
    T.IdCustomer,
    Y.sales_year,
    ROUND(T.lifetime_spend / T.purchase_years, 2) AS avg_annual_spend,
    ROUND(T.lifetime_qty / T.purchase_years, 2) AS avg_qty_per_year,
    Y.annual_spend,
    Y.previous_year_spend,
    ROUND(
        100.0 * (Y.annual_spend - Y.previous_year_spend)
        / NULLIF(Y.previous_year_spend, 0),
        2
    ) AS yoy_spend_change_pct
FROM top_cust AS T
JOIN yearly_change AS Y
    ON T.IdCustomer = Y.IdCustomer
ORDER BY T.lifetime_spend DESC, T.IdCustomer, Y.sales_year;


#################### COMPLETED ####################